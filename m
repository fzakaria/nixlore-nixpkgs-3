From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Remove use of builderDefsPackage in font packages.
Date: Thu, 11 Jun 2015 22:30:56 +0000
Message-ID: <8297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8297
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With this change they now use `stdenv.mkDerivation` instead. Also some minor cleanups such as URL fixes, adding version numbers, adding descriptions, etc.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8297
base-commit: 093b2de396c7f6a6ea1fab1dc5f3b527bf672bc9
