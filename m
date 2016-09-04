From: "nico202" <nico202@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: freetts not installing
Date: Sun, 04 Sep 2016 09:25:02 +0000
Message-ID: <18282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18282
X-GitHub-Login: nico202
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

freetts won't compile, since ant is missing a jdk/jre
### Steps to reproduce

nix-env -iA nixos.freetts (on NixOS)
## Technical details
- System: 16.09pre90254.6b20d5b (Flounder)
- Nix version: nix-env (Nix) 1.11.3
- Nixpkgs version: "16.09pre90254.6b20d5b"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18282
