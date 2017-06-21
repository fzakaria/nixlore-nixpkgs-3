From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pythonPackages.pygraphviz is broken
Date: Wed, 21 Jun 2017 09:07:07 +0000
Message-ID: <26738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26738
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
The package pythonPackages.pygraphviz (also for python3Packages) fails to build. See nix-build output
[pythonPackages.pygraphviz-1.4.rc1.txt](https://github.com/NixOS/nixpkgs/files/1090956/pythonPackages.pygraphviz-1.4.rc1.txt)

### Steps to reproduce
`nix-build -A pythonPackages.pygraphviz`

## Technical details

* System: 17.03pre103552.cb90e6a036 (Gorilla)
* Nix version: nix-env (Nix) 1.11.10
* Nixpkgs version: 17.03pre103552.cb90e6a036
* Sandboxing enabled: false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26738
