From: "nshalman" <nshalman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: policycoreutils: semanage: python can't find seobjec module
Date: Fri, 06 May 2016 15:00:57 +0000
Message-ID: <15274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15274
X-GitHub-Login: nshalman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

python can't find the `seobject`.
### Steps to reproduce
- install policycoreutil
- invoke semanage
## Technical details
- System: NixOS netboot built from nixpkgs master
- Nix version: 1.11.2
- Nixpkgs version: nixpkgs master branch

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15274
