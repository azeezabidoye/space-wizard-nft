// SPDX-License-Identifier: MIT
pragma solidity ^0.8.28;

import "@openzeppelin/contracts/token/ERC721/ERC721.sol";
import "@openzeppelin/contracts/utils/Base64.sol";
import "@openzeppelin/contracts/utils/Strings.sol";

contract SpaceWizardNFT is ERC721 {
    using Strings for uint;
    uint256 public tokenId;

    constructor() ERC721("SpaceWizNFT", "SWFT") {
        tokenId = 1;
    }

    event NFTMinted(address indexed owner, uint256 tokenId);

    function generateSVG() internal pure returns (string memory) {
        string memory svg = string(
            abi.encodePacked(
                '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 500 500">'
    '<defs>'
    '<linearGradient id="bgGradient" x1="0%" y1="0%" x2="0%" y2="100%">'
    '<stop offset="0%" stop-color="#0d0d2b"/>'
    '<stop offset="60%" stop-color="#1a0533"/>'
    '<stop offset="100%" stop-color="#000000"/>'
    '</linearGradient>'
    '<radialGradient id="glowOrb" cx="50%" cy="50%" r="50%">'
    '<stop offset="0%" stop-color="#a855f7" stop-opacity="1"/>'
    '<stop offset="100%" stop-color="#a855f7" stop-opacity="0"/>'
    '</radialGradient>'
    '<filter id="glow" x="-30%" y="-30%" width="160%" height="160%">'
    '<feGaussianBlur stdDeviation="6" result="blur"/>'
    '<feComposite in="SourceGraphic" in2="blur" operator="over"/>'
    '</filter>'
    '<filter id="softglow" x="-20%" y="-20%" width="140%" height="140%">'
    '<feGaussianBlur stdDeviation="3" result="blur"/>'
    '<feComposite in="SourceGraphic" in2="blur" operator="over"/>'
    '</filter>'
    '</defs>'

    // Background
    '<rect width="100%" height="100%" rx="15" ry="15" fill="url(#bgGradient)"/>'

    // Stars scattered in background
    '<circle cx="60"  cy="40"  r="1.5" fill="#ffffff" opacity="0.8"/>'
    '<circle cx="150" cy="80"  r="1"   fill="#ffffff" opacity="0.6"/>'
    '<circle cx="320" cy="30"  r="2"   fill="#ffffff" opacity="0.9"/>'
    '<circle cx="440" cy="60"  r="1.5" fill="#ffffff" opacity="0.7"/>'
    '<circle cx="90"  cy="200" r="1"   fill="#ffffff" opacity="0.5"/>'
    '<circle cx="420" cy="180" r="1.5" fill="#ffffff" opacity="0.8"/>'
    '<circle cx="470" cy="300" r="1"   fill="#ffffff" opacity="0.6"/>'
    '<circle cx="30"  cy="350" r="2"   fill="#ffffff" opacity="0.7"/>'

    // Glowing orb the wizard holds (bottom left hand)
    '<circle cx="155" cy="280" r="25" fill="url(#glowOrb)" opacity="0.6"/>'
    '<circle cx="155" cy="280" r="14" fill="#c084fc" filter="url(#glow)"/>'

    // Wizard robe / body (wider, robe-like triangle)
    '<polygon points="250,190 185,400 315,400" fill="#2e1065" stroke="#a855f7" stroke-width="2"/>'

    // Robe detail lines
    '<line x1="250" y1="200" x2="220" y2="380" stroke="#7c3aed" stroke-width="1" opacity="0.6"/>'
    '<line x1="250" y1="200" x2="280" y2="380" stroke="#7c3aed" stroke-width="1" opacity="0.6"/>'

    // Left arm (holding orb)
    '<path d="M220 230 L165 268 L172 282 L228 248" fill="#2e1065" stroke="#a855f7" stroke-width="2"/>'

    // Right arm (raised, casting spell)
    '<path d="M280 230 L340 190 L347 206 L284 244" fill="#2e1065" stroke="#a855f7" stroke-width="2"/>'

    // Spell sparks at right hand tip
    '<circle cx="343" cy="198" r="8"  fill="#facc15" filter="url(#glow)"/>'
    '<line x1="343" y1="185" x2="355" y2="165" stroke="#facc15" stroke-width="2" opacity="0.9"/>'
    '<line x1="355" y1="195" x2="372" y2="188" stroke="#facc15" stroke-width="2" opacity="0.8"/>'
    '<line x1="350" y1="207" x2="368" y2="215" stroke="#facc15" stroke-width="2" opacity="0.7"/>'

    // Neck
    '<rect x="240" y="155" width="20" height="30" rx="5" fill="#fbbf24" stroke="#a855f7" stroke-width="1"/>'

    // Head
    '<circle cx="250" cy="135" r="38" fill="#fbbf24" stroke="#a855f7" stroke-width="2"/>'

    // Eyes (glowing)
    '<circle cx="237" cy="130" r="6" fill="#ffffff"/>'
    '<circle cx="263" cy="130" r="6" fill="#ffffff"/>'
    '<circle cx="238" cy="131" r="3" fill="#7c3aed" filter="url(#softglow)"/>'
    '<circle cx="264" cy="131" r="3" fill="#7c3aed" filter="url(#softglow)"/>'

    // Mouth (smirk)
    '<path d="M241 148 Q250 155 259 148" fill="none" stroke="#7c3aed" stroke-width="2" stroke-linecap="round"/>'

    // Wizard hat brim
    '<ellipse cx="250" cy="100" rx="52" ry="12" fill="#1e1b4b" stroke="#a855f7" stroke-width="1.5"/>'

    // Wizard hat cone
    '<polygon points="250,15 200,100 300,100" fill="#1e1b4b" stroke="#a855f7" stroke-width="2"/>'

    // Hat star decoration
    '<polygon points="250,40 253,50 263,50 255,56 258,66 250,60 242,66 245,56 237,50 247,50"'
    ' fill="#facc15" filter="url(#softglow)"/>'

    // Legs (hidden under robe, just feet peeking out)
    '<ellipse cx="218" cy="400" rx="14" ry="7" fill="#1e1b4b" stroke="#a855f7" stroke-width="1"/>'
    '<ellipse cx="282" cy="400" rx="14" ry="7" fill="#1e1b4b" stroke="#a855f7" stroke-width="1"/>'

    // Bottom badge background
    '<rect x="120" y="438" width="260" height="42" rx="12" ry="12" fill="rgba(168,85,247,0.2)" stroke="#a855f7" stroke-width="1.5"/>'

    // Main title text
    '<text x="250" y="455" font-family="Georgia, serif" font-size="13" text-anchor="middle"'
    ' fill="#e9d5ff" letter-spacing="3">SPACE WIZARD GUILD</text>'
    '<text x="250" y="472" font-family="Impact, sans-serif" font-size="16" text-anchor="middle"'
    ' fill="#facc15" filter="url(#softglow)" letter-spacing="2">ARCANE MASTER #042</text>'

    '</svg>'
            )
        );
        return
            string(
                abi.encodePacked(
                    "data:image/svg+xml;base64,",
                    Base64.encode(bytes(svg))
                )
            );
    }

    function mintNFT() public {
        tokenId++;
        _safeMint(msg.sender, tokenId);
        emit NFTMinted(msg.sender, tokenId);
    }

    function tokenURI(
        uint256 tokenTxId
    ) public view override returns (string memory) {
        ownerOf(tokenTxId);

        string memory name = string(
            abi.encodePacked("cece ", Strings.toString(tokenTxId))
        );
        string memory description = "My NFT";
        string memory image = generateSVG();

        string memory json = string(
            abi.encodePacked(
                '{"name": "',
                name,
                '", ',
                '"description": "',
                description,
                '", ',
                '"image": "',
                image,
                '"}'
            )
        );
        return
            string(
                abi.encodePacked(
                    "data:application/json;base64,",
                    Base64.encode(bytes(json))
                )
            );
    }
}
