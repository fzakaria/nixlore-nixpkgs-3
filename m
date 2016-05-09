From: "yacinehmito" <yacinehmito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Idris doesn't build because tests fail
Date: Mon, 09 May 2016 07:49:26 +0000
Message-ID: <15314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15314
X-GitHub-Login: yacinehmito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Idris doesn't compile using nix.
See https://github.com/idris-lang/Idris-dev/issues/3155
### Steps to reproduce
```
nix-env -iA nixos.haskellPackages.idris
```
## Technical details
- System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
```
16.09pre82105.7465bcd (Flounder)
```
- Nix version: (run `nix-env --version`)
```
nix-env (Nix) 1.11.2
```
- Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
```
"16.09pre82105.7465bcd"
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15314
