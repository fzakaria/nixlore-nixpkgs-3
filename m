From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix from nixpkgs 18.03 fails to build on Darwin
Date: Wed, 30 May 2018 19:08:15 +0000
Message-ID: <41277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41277
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
https://hydra.nixos.org/build/74965578

The culprit appears to be in doInstallCheck

### Steps to reproduce
nix build nixpkgs.nix

## Technical details
nixpkgs rev fdb5ba4cdf9f61e3cba204cbb5b1f81e49231958

---
GitHub: https://github.com/NixOS/nixpkgs/issues/41277
