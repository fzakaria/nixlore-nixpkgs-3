From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: perlPackages.DBDPg and thus Hydra fails to build
Date: Tue, 29 May 2018 09:16:01 +0000
Message-ID: <41199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41199
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
https://hydra.nixos.org/build/75040700

### Steps to reproduce
```
nix-build '<nixpkgs>' -A perlPackages.DBDPg
```
## Technical details
nixpkgs rev ab6d08132daea7cfc8437027f156d6bf9f64941a

---
GitHub: https://github.com/NixOS/nixpkgs/issues/41199
