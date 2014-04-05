From: "alexanderkjeldaas" <alexanderkjeldaas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] Add trusted computing components
Date: Sat, 05 Apr 2014 07:03:39 +0000
Message-ID: <2129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2129
X-GitHub-Login: alexanderkjeldaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds software components needed to work with the Trusted Platform Module (TPM) as well as trusted boot, and remote attestation.

tboot - trusted boot
sinit - Intel TXT modules for motherboard bioses where this is not integrated with the BIOS
tpm-quote-tools - Remote attestation tools
rngd - rngd should not touch the TPM
tcsd - The Trusted Computing Group Software Stack (TSS) daemon which interfaces with the TPM

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2129
base-commit: 3ce6ce149e8f9c27367c94c3c024ab04be89e7eb
