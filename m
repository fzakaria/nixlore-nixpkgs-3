From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/31] Move Python modules/packages to python-packages.nix
Date: Wed, 09 Dec 2015 09:11:09 +0000
Message-ID: <11572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11572
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See #11567.

To do:
- [x] Fix `bsddb3`, `--berkeley-db` flag seems to be ignored when building wheel. Luckily we could set an environment variable instead as well.
- [x] Fix `pyside`, imports fine with both 2.7 and 3.4. Version 3.5 is not supported.
- [x] pygame doesn't seem to work with Python 3 because somewhere `python` is called. Haven't found out where, so disabled for py3k for now.

Optionally:
- [ ] Move more packages ...
- [ ] Add libPrefix: https://github.com/NixOS/nixpkgs/issues/1468

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11572
base-commit: ffb72182a6f24f1da90961f34450ee66c2680a61
