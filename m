From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sonic-pi does not build
Date: Sat, 11 Jun 2016 14:27:39 +0000
Message-ID: <16143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16143
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`sonic-pi` does not build. An update to the latest version (`2.10.0`, of course without modificating anything besides the hash and the version number) doesn't build either.
### Steps to reproduce

`nix-shell -p sonic-pi [--cores 8 -j 16]`
## Technical details
- System: 16.09pre84107.be5b596 (Flounder)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: "16.09pre84674.fbde3a7"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16143
