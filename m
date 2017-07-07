From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: unzipNLS does not build
Date: Fri, 07 Jul 2017 13:27:05 +0000
Message-ID: <27207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27207
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

A `nix-build -A unzipNLS` fails because a patch doesn't apply cleanly. The failure occurs since bef622a4e836999da0d398f78f3968f6b7c629b3 and 95c8277701fb746ad4d91841de494ee869886991.
The expression can be found at `pkgs/tools/archivers/unzip/default.nix`.

cc @Ericson2314

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27207
