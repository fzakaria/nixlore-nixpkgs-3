From: "phanimahesh" <phanimahesh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: broken package: salt
Date: Wed, 16 Nov 2016 08:59:39 +0000
Message-ID: <20458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20458
X-GitHub-Login: phanimahesh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

salt and related commands segfault on start

### Steps to reproduce
```
nix-env -iA nixpkgs.salt
salt
```
## Technical details

* System: Ubuntu xenial
* Nix version: nix 1.11.4
* Nixpkgs version: 17.03pre95473.843cfd6

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20458
