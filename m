From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Python package set: normalize all attribute names
Date: Sat, 03 Nov 2018 13:54:43 +0000
Message-ID: <49691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49691
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The convention in `python-packages.nix` is to use [normalized names](https://www.python.org/dev/peps/pep-0503/#normalized-names) although far from every attribute fulfills this requirement.

Having all packages conform will simplify things for automation.

Note that the scope is only the attribute names, and not the `pname` attributes.

cc @costrouc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/49691
