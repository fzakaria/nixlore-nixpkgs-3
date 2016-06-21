From: "heilkn" <heilkn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: build-support/release/functions.sh not all jar files have a manifest
Date: Tue, 21 Jun 2016 21:48:02 +0000
Message-ID: <16409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16409
X-GitHub-Login: heilkn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When antBuild is used to install a package that provides jar files it calls
canonicalizeJarManifest from functions.sh
Problem: Not every jar archive does provide a manifest file.

Please consider to apply the attached patch.
[functions.sh.txt](https://github.com/NixOS/nixpkgs/files/326670/functions.sh.txt)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16409
