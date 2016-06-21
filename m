From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pandoc-crossref fails because of missing dependency: template-haskell >=2.4 && <2.11
Date: Tue, 21 Jun 2016 10:55:57 +0000
Message-ID: <16393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16393
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

On lastest unstable channel, pandoc-crossref fails because of missing dependency: template-haskell >=2.4 && <2.11
### Steps to reproduce

nix-shell -p haskellPackages.pandoc-crossref
## Technical details
- System: 16.09pre85639.453086a (Flounder)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: "16.09pre85639.453086a"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16393
