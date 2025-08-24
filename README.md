# PixelProof 📸⛓️

*Decentralized Image Authentication & NFT Marketplace*

## Overview

PixelProof is a Web3 platform that revolutionizes digital photography and art sharing by providing immutable proof of authenticity, ownership, and creation timestamps. Artists and photographers can mint their images as NFTs, share them in curated galleries, and monetize their work while maintaining full provenance tracking.

## Key Features

### 🎨 Core Functionality
- **Instant NFT Minting**: Transform any image into an authenticated NFT with metadata preservation
- **Decentralized Storage**: Images stored on IPFS with blockchain references
- **Authenticity Verification**: Cryptographic proof of original creation and ownership
- **Social Galleries**: Create and share curated collections with the community
- **Royalty System**: Automatic creator royalties on secondary sales
- **Licensing Marketplace**: Sell usage rights without transferring ownership

### 🔐 Authentication Features
- **Camera Signature Verification**: Validate images were taken with specific devices
- **Timestamp Immutability**: Blockchain-verified creation dates
- **Location Tagging**: Optional GPS coordinates with privacy controls
- **Edit History**: Track and verify any post-processing modifications
- **Batch Authentication**: Mint entire photo shoots or series efficiently

### 💰 Monetization
- **Direct Sales**: Sell original NFTs to collectors
- **License Marketplace**: Rent usage rights for commercial/editorial use
- **Gallery Exhibitions**: Participate in curated virtual exhibitions
- **Community Rewards**: Earn tokens for platform participation and curation
- **Staking Rewards**: Stake platform tokens to earn from transaction fees

### 🌐 Social Features
- **Artist Profiles**: Showcase portfolios with verified credentials
- **Community Voting**: Participate in gallery curation and feature selections
- **Collaborative Collections**: Create joint exhibitions with other artists
- **Achievement System**: Unlock badges and recognition milestones
- **Discovery Engine**: AI-powered recommendation system for collectors

## Technology Stack

- **Blockchain**: Stacks (Bitcoin Layer 2) with Clarity Smart Contracts
- **Storage**: IPFS for decentralized image hosting
- **Frontend**: Next.js with Web3 wallet integration
- **Authentication**: Stacks Connect for wallet connectivity
- **Image Processing**: Client-side compression and metadata extraction
- **APIs**: RESTful backend for off-chain data and search functionality

## Smart Contract Architecture

### Primary Contracts
1. **PixelProof NFT Contract**: Core NFT functionality with enhanced metadata
2. **Marketplace Contract**: Trading, auctions, and royalty distribution
3. **Licensing Contract**: Usage rights management and rental system
4. **Gallery Contract**: Community curation and exhibition management
5. **Governance Contract**: Platform governance and feature voting
6. **Staking Contract**: Token staking and reward distribution

## Getting Started

### Prerequisites
- Node.js 18+
- Stacks wallet (Hiro Wallet recommended)
- IPFS node access (Pinata for production)

### Installation

```bash
# Clone the repository
git clone https://github.com/your-org/pixelproof.git
cd pixelproof

# Install dependencies
npm install

# Set up environment variables
cp .env.example .env.local
# Edit .env.local with your configuration

# Start development server
npm run dev
```

### Environment Configuration

```bash
# .env.local
NEXT_PUBLIC_STACKS_NETWORK=testnet
NEXT_PUBLIC_STACKS_API_URL=https://api.testnet.hiro.so
PINATA_API_KEY=your_pinata_key
PINATA_SECRET_KEY=your_pinata_secret
DATABASE_URL=your_postgres_connection
NEXTAUTH_SECRET=your_nextauth_secret
```

## Usage Examples

### Minting an Image NFT

```typescript
import { mintImage } from './contracts/pixelproof-nft';

const imageData = {
  file: selectedFile,
  title: "Sunset Over Mountains",
  description: "Captured during golden hour...",
  tags: ["landscape", "nature", "photography"],
  location: { lat: 40.7128, lng: -74.0060 }, // Optional
  cameraInfo: extractedMetadata.camera
};

const txId = await mintImage(imageData);
```

### Creating a Gallery

```typescript
import { createGallery } from './contracts/gallery-contract';

const galleryData = {
  name: "Urban Landscapes 2024",
  description: "A collection of cityscapes...",
  isPublic: true,
  curationFee: 100, // STX micro-tokens
  maxImages: 50
};

await createGallery(galleryData);
```

### Licensing an Image

```typescript
import { createLicense } from './contracts/licensing-contract';

const licenseTerms = {
  nftId: 123,
  licenseType: "commercial",
  duration: 365, // days
  price: 1000000, // micro-STX
  restrictions: ["no-resale", "attribution-required"]
};

await createLicense(licenseTerms);
```

## Roadmap

### Phase 1: MVP (Q1 2024)
- [x] Basic NFT minting and marketplace
- [x] IPFS integration
- [x] Wallet connectivity
- [ ] Gallery creation
- [ ] Basic authentication features

### Phase 2: Enhanced Features (Q2 2024)
- [ ] Licensing marketplace
- [ ] Advanced metadata verification
- [ ] Mobile app (React Native)
- [ ] Batch minting tools
- [ ] Community governance launch

### Phase 3: Advanced Platform (Q3 2024)
- [ ] AI-powered curation
- [ ] Cross-chain bridge (Ethereum)
- [ ] Professional photographer partnerships
- [ ] Enterprise licensing solutions
- [ ] Advanced analytics dashboard

### Phase 4: Ecosystem Expansion (Q4 2024)
- [ ] API for third-party integrations
- [ ] Physical print ordering system
- [ ] Museum and gallery partnerships
- [ ] Educational content platform
- [ ] Global photography contests

## Contributing

We welcome contributions! Please see our [Contributing Guidelines](CONTRIBUTING.md) for details on:

- Code style and standards
- Pull request process
- Issue reporting
- Community guidelines
- Development setup

### Development Workflow

```bash
# Create feature branch
git checkout -b feature/your-feature-name

# Make changes and test
npm run test
npm run lint

# Submit pull request with detailed description
```

## Security

PixelProof takes security seriously. Please report vulnerabilities to security@pixelproof.io. 

### Security Features
- Smart contract audits before mainnet deployment
- IPFS content addressing for tamper-proof storage
- Multi-signature wallet support for high-value transactions
- Rate limiting and DDoS protection
- Regular security assessments

## License

MIT License - see [LICENSE.md](LICENSE.md) for details.

---

*"Proving authenticity, one pixel at a time"* 📸✨
