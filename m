From: "ArtUshak" <ArtUshak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Installing cabal2nix 2.4 via nix-env fails on running doctests
Date: Sat, 19 Aug 2017 13:47:57 +0000
Message-ID: <28403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28403
X-GitHub-Login: ArtUshak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Installing cabal2nix 2.4 via nix-env fails on running doctests (see [log.txt](https://github.com/NixOS/nixpkgs/files/1236386/log.txt))

### Steps to reproduce
`$ nix-env -i cabal2nix`

## Technical details
* System: Ubuntu 16.04.3 LTS
* Nix version: 1.11.13
* Nixpkgs version: 17.09pre112229.e619ace733
* Sandboxing enabled: /etc/nix/nix.conf

---
GitHub: https://github.com/NixOS/nixpkgs/issues/28403
