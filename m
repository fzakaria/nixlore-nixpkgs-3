From: "abuibrahim" <abuibrahim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixops 1.4 is broken
Date: Wed, 30 Nov 2016 21:57:57 +0000
Message-ID: <20823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20823
X-GitHub-Login: abuibrahim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

$ nixops --version
Traceback (most recent call last):
  File "/nix/store/ni55r1wq3wp907bii23wzxnji0myd296-nixops-1.4/bin/..nixops-wrapped-wrapped", line 5, in <module>
    from nixops import deployment
  File "/nix/store/ni55r1wq3wp907bii23wzxnji0myd296-nixops-1.4/lib/python2.7/site-packages/nixops/deployment.py", line 15, in <module>
    import nixops.statefile
  File "/nix/store/ni55r1wq3wp907bii23wzxnji0myd296-nixops-1.4/lib/python2.7/site-packages/nixops/statefile.py", line 6, in <module>
    import sqlite3
  File "/nix/store/rawxj3af8l2sbxv6kpclwx5f1gdxi631-python-2.7.12/lib/python2.7/sqlite3/__init__.py", line 24, in <module>
    from dbapi2 import *
  File "/nix/store/rawxj3af8l2sbxv6kpclwx5f1gdxi631-python-2.7.12/lib/python2.7/sqlite3/dbapi2.py", line 28, in <module>
    from _sqlite3 import *
ImportError: No module named _sqlite3

### Steps to reproduce

## Technical details

* System: (NixOS: 16.09.1149.e360c72 (Flounder))
* Nix version: (1.11.4)
* Nixpkgs version: (16.09.1149.e360c72)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20823
