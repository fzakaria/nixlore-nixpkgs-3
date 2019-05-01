From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: py: Could not find a version that satisfies the requirement pluggy
Date: Wed, 01 May 2019 22:42:29 +0000
Message-ID: <60684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60684
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm new to packaging python on nix and have a WIP here: https://github.com/tbenst/nixpkgs/blob/01d32d962f25b0b7f6751c81eab819f0ed0bcbdc/pkgs/development/python-modules/deeplabcut/default.nix. The problem I'm seeing is,
```
Collecting pluggy<0.7,>=0.5 (from pytest==3.3.1)
  Could not find a version that satisfies the requirement pluggy<0.7,>=0.5 (from pytest==3.3.1) (from versions: )
No matching distribution found for pluggy<0.7,>=0.5 (from pytest==3.3.1)
```
Any tips on how in general to handle such restrictive version requirements on Nix? Thanks!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/60684
