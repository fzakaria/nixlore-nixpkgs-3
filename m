From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Some packages are missing source repositories
Date: Thu, 19 May 2016 12:11:28 +0000
Message-ID: <15558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15558
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

At least the following attributes cannot be fetched from git:
- [x] "caneda.src"
- [x] "ocamlPackages.bitstring_git.src"
- [x] "path64.src"
- [x] "urbit.src"
- [x] "vfdecrypt.src"
### Steps to reproduce

nix-build -A <attr> --check
## Technical details
- System: 16.09.git.daaf592
- Nix version: 1.11.2
- Nixpkgs version: 16.09.git.daaf592

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15558
