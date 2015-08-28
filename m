From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] importlib: disable for Python>2.6 and PyPy
Date: Fri, 28 Aug 2015 13:10:40 +0000
Message-ID: <9491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9491
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

importlib is part of the standard library for Python > 2.6 and PyPy.

Tested with nix-shell for all *Packages.importlib versions.
#9471

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9491
base-commit: 6b866a37fc62321b42a6dd82f058d5c152c1c6e7
