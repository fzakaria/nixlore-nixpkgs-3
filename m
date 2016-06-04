From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: khal does no longer build
Date: Sat, 04 Jun 2016 20:10:36 +0000
Message-ID: <15981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15981
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`khal` does not build, neither the old version (0.7.0) nor the newer version in nixpkgs (0.8.2).
### Steps to reproduce

`nix-build -A nixpkgs.khal` on latest or one of the older unstable channels.
## Technical details
- System: 16.09pre84107.be5b596 (Flounder)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: "16.09pre84674.fbde3a7"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15981
