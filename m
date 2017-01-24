From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: trustedGrub build broken
Date: Tue, 24 Jan 2017 16:53:40 +0000
Message-ID: <22099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22099
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

TrustedGrub fails to build.
```
make[2]: *** [Makefile:7543: libgrubmods_a-grub_script.yy.o] Error 1
```
### Steps to reproduce
```
nix-build '<nixpkgs>' -A trustedGrub
```
## Technical details

* System: 17.03pre98682.f673243 (Gorilla)
* Nix version: 1.11.4
* Nixpkgs version: 17.03pre98682.f673243

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22099
