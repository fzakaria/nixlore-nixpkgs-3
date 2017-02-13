From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Darcs broken in master
Date: Mon, 13 Feb 2017 22:34:00 +0000
Message-ID: <22765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22765
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I cannot find a version of Haskell packages that would allow me to build Darcs.

### Steps to reproduce

`nix-build '<nixpkgs>' -a darcs`

## Technical details

NixPkgs cda4a4dcfce277b93b87be49945ed44f61483ee1 (~2017-02-13 22:30 UTC)
x86_64, sandboxed builds

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22765
