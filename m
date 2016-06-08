From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: php 5.5 and 7.0 have no binary substitutes
Date: Wed, 08 Jun 2016 11:05:50 +0000
Message-ID: <16068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16068
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

php [5.5](http://hydra.nixos.org/search?query=php55) and [7.0](http://hydra.nixos.org/search?query=php70) are not built on Hydra and thus have no binary substitutes.
### Steps to reproduce

`nix-shell -p php70` or `nix-shell -p php56` will trigger a source build.
## Technical details
- System: NixOS 16.09pre84171.6d16979 (Flounder)
- Nix version: 1.11.2
- Nixpkgs version: 16.09pre84171.6d16979

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16068
