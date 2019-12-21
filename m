From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pythonPackages.tox is broken
Date: Sat, 21 Dec 2019 20:31:57 +0000
Message-ID: <76150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76150
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Broken by https://github.com/NixOS/nixpkgs/commit/5d95fcbd6ec57ee9fc150a139b6be0890fc01504 (tested `nix-build -I nixpkgs=. -A "python3Packages.tox"` build before and after)
```
ERROR: Could not find a version that satisfies the requirement importlib-metadata<2,>=1.1.0; python_version < "3.8" (from tox==3.14.2) (from versions: none)
ERROR: No matching distribution found for importlib-metadata<2,>=1.1.0; python_version < "3.8" (from tox==3.14.2)
```
Maintainer information:
@FRidh @

---
GitHub: https://github.com/NixOS/nixpkgs/issues/76150
