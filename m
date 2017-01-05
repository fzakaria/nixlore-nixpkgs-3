From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pythonPackages.pycrypto: deprecate in favor of pycryptodome
Date: Thu, 05 Jan 2017 09:29:28 +0000
Message-ID: <21671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21671
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`pycrypto` is a package that hasn't been maintained for a long time now. A maintained fork and drop-in replacement is `pycryptodome`. Therefore, we should get rid of `pycrypto` and use `pycryptodome`.

Packages typically have `pycrypto` as `install_requires` either in `setup.py` or `requirements.txt`. Packages that have this should be patched.

https://pycryptodome.readthedocs.io/en/latest/src/introduction.html

## Technical details

This applies to both  16.09 and master.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21671
