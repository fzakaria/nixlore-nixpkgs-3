From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: trilium: has two desktop files
Date: Fri, 27 Dec 2019 02:37:54 +0000
Message-ID: <76567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76567
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The Trilium Desktop App has two desktop files

**To Reproduce**
Steps to reproduce the behavior:
1. Install trilium
2. Open the menu

**Expected behavior**
There should be one

**Screenshots**
![screenshot](https://user-images.githubusercontent.com/7735145/71497794-1c964800-285a-11ea-8f48-90d34ca9619c.png)


**Additional context**
/nix/store/y961ny44rfl33ismx3njads6y224lj7g-trilium-desktop-0.38.2
latest master

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.91, NixOS, 20.03pre-git (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.1`
 - channels(maciej): `"nixpkgs-20.03pre205792.fb1bc1b891f"`
 - channels(root): `"nixos-20.03pre206438.a06925d8c60"`
 - nixpkgs: `/home/maciej/.nix-defexpr/channels/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
 - trilium
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/76567
