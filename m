From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] tptp: 6.1.0 -> 6.3.0, and get rid of builderDefsPackage
Date: Fri, 29 Jan 2016 09:38:28 +0000
Message-ID: <12664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12664
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TPTP contains one binary executable for 64-bit linux, but all other scripts (and the gigabytes of problem files) should work fine on other platforms, hence I've set platforms to `platforms.all`.

cc maintainer @7c6f434c

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12664
base-commit: 4f8f5732fc1a24329cbe5f7eb9dcb7599e282a0c
