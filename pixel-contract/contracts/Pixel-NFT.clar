;; PixelProof NFT Contract
;; Simple SIP-009 Compliant NFT for Image Authentication
;; Version: 1.0.0

;; ============================================
;; CONSTANTS & ERROR CODES
;; ============================================

(define-constant CONTRACT-OWNER tx-sender)
(define-constant ERR-OWNER-ONLY (err u100))
(define-constant ERR-NOT-TOKEN-OWNER (err u101))
(define-constant ERR-NOT-FOUND (err u102))
(define-constant ERR-TOKEN-EXISTS (err u104))
(define-constant ERR-UNAUTHORIZED (err u105))
(define-constant ERR-INVALID-METADATA (err u106))

;; ============================================
;; DATA VARIABLES
;; ============================================

(define-data-var last-token-id uint u0)
(define-data-var contract-uri (string-ascii 256) "https://api.pixelproof.io/contract-metadata")
(define-data-var minting-enabled bool true)

;; ============================================
;; DATA MAPS
;; ============================================

;; Core NFT data
(define-map token-owner uint principal)
(define-map token-approvals uint principal)
(define-map operator-approvals {owner: principal, operator: principal} bool)

;; Enhanced metadata for PixelProof
(define-map token-metadata 
  uint 
  {
    ipfs-hash: (string-ascii 64),
    title: (string-utf8 128),
    description: (string-utf8 512),
    image-hash: (string-ascii 128),
    creator: principal,
    mint-timestamp: uint
  }
)

;; ============================================
;; SIP-009 TRAIT FUNCTIONS
;; ============================================

;; Get last token ID
(define-read-only (get-last-token-id)
  (ok (var-get last-token-id))
)

;; Get token URI
(define-read-only (get-token-uri (token-id uint))
  (if (is-some (map-get? token-owner token-id))
    (ok (some (concat "https://api.pixelproof.io/metadata/" (uint-to-ascii token-id))))
    (err ERR-NOT-FOUND)
  )
)

;; Get token owner
(define-read-only (get-owner (token-id uint))
  (ok (map-get? token-owner token-id))
)

;; Transfer function
(define-public (transfer (token-id uint) (sender principal) (recipient principal))
  (begin
    ;; Validate sender is tx-sender
    (asserts! (is-eq tx-sender sender) ERR-NOT-TOKEN-OWNER)
    
    ;; Validate token exists and sender owns it
    (asserts! (is-eq (some sender) (map-get? token-owner token-id)) ERR-NOT-TOKEN-OWNER)
    
    ;; Clear any existing approvals
    (map-delete token-approvals token-id)
    
    ;; Transfer ownership
    (map-set token-owner token-id recipient)
    
    ;; Emit transfer event
    (print {
      event-type: "transfer",
      token-id: token-id,
      sender: sender,
      recipient: recipient,
      block-height: stacks-block-height
    })
    
    (ok true)
  )
)

;; ============================================
;; APPROVAL FUNCTIONS
;; ============================================

;; Set approval for specific token
(define-public (set-approved (token-id uint) (approved principal))
  (let (
    (owner (unwrap! (map-get? token-owner token-id) ERR-NOT-FOUND))
  )
    (asserts! (is-eq tx-sender owner) ERR-NOT-TOKEN-OWNER)
    (map-set token-approvals token-id approved)
    (ok true)
  )
)

;; Set approval for all tokens
(define-public (set-approval-for-all (operator principal) (approved bool))
  (begin
    (map-set operator-approvals {owner: tx-sender, operator: operator} approved)
    (ok true)
  )
)

;; Get approved for specific token
(define-read-only (get-approved (token-id uint))
  (ok (map-get? token-approvals token-id))
)

;; Check if approved for all
(define-read-only (is-approved-for-all (owner principal) (operator principal))
  (default-to false (map-get? operator-approvals {owner: owner, operator: operator}))
)

;; ============================================
;; MINTING FUNCTIONS
;; ============================================

;; Mint NFT with metadata
(define-public (mint-nft 
  (recipient principal)
  (ipfs-hash (string-ascii 64))
  (title (string-utf8 128))
  (description (string-utf8 512))
  (image-hash (string-ascii 128))
)
  (let (
    (token-id (+ (var-get last-token-id) u1))
  )
    ;; Validations
    (asserts! (var-get minting-enabled) ERR-UNAUTHORIZED)
    (asserts! (> (len title) u0) ERR-INVALID-METADATA)
    (asserts! (> (len ipfs-hash) u0) ERR-INVALID-METADATA)
    (asserts! (> (len image-hash) u0) ERR-INVALID-METADATA)
    
    ;; Set token ownership
    (map-set token-owner token-id recipient)
    
    ;; Set metadata
    (map-set token-metadata token-id {
      ipfs-hash: ipfs-hash,
      title: title,
      description: description,
      image-hash: image-hash,
      creator: tx-sender,
      mint-timestamp: stacks-block-height
    })
    
    ;; Update last token ID
    (var-set last-token-id token-id)
    
    ;; Emit mint event
    (print {
      event-type: "mint",
      token-id: token-id,
      recipient: recipient,
      creator: tx-sender,
      ipfs-hash: ipfs-hash,
      image-hash: image-hash
    })
    
    (ok token-id)
  )
)

;; ============================================
;; METADATA FUNCTIONS
;; ============================================

;; Get token metadata
(define-read-only (get-token-metadata (token-id uint))
  (map-get? token-metadata token-id)
)

;; ============================================
;; ADMIN FUNCTIONS
;; ============================================

;; Toggle minting
(define-public (set-minting-enabled (enabled bool))
  (begin
    (asserts! (is-eq tx-sender CONTRACT-OWNER) ERR-OWNER-ONLY)
    (var-set minting-enabled enabled)
    (ok true)
  )
)

;; Update contract URI
(define-public (set-contract-uri (uri (string-ascii 256)))
  (begin
    (asserts! (is-eq tx-sender CONTRACT-OWNER) ERR-OWNER-ONLY)
    (var-set contract-uri uri)
    (ok true)
  )
)

;; ============================================
;; UTILITY FUNCTIONS
;; ============================================

;; Check if token exists
(define-read-only (token-exists (token-id uint))
  (is-some (map-get? token-owner token-id))
)

;; Get contract info
(define-read-only (get-contract-info)
  {
    name: "PixelProof NFT",
    version: "1.0.0",
    description: "SIP-009 compliant NFT for image authentication",
    total-supply: (var-get last-token-id),
    minting-enabled: (var-get minting-enabled),
    contract-uri: (var-get contract-uri)
  }
)

;; Convert uint to ascii string
(define-private (uint-to-ascii (value uint))
  (if (<= value u9)
    (unwrap-panic (element-at "0123456789" value))
    (get r (fold uint-to-ascii-fold
      0x000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
      {v: value, r: ""}))
  )
)

(define-private (uint-to-ascii-fold (i (buff 1)) (d {v: uint, r: (string-ascii 39)}))
  (if (> (get v d) u0)
    {
      v: (/ (get v d) u10),
      r: (unwrap-panic (as-max-len? (concat (unwrap-panic (element-at "0123456789" (mod (get v d) u10))) (get r d)) u39))
    }
    d
  )
)