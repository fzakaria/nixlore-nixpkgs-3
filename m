From: "jb55" <jb55@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cudatoolkit: generalize derivations, add cuda7
Date: Sat, 04 Jul 2015 20:24:53 +0000
Message-ID: <8641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8641
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is not much different between the cudatoolkit
expressions:

```
pkgs/development/compilers/cudatoolkit/5.5.nix
pkgs/development/compilers/cudatoolkit/6.0.nix
pkgs/development/compilers/cudatoolkit/6.5.nix
```

This commit removes those and replaces them with

```
pkgs/development/compilers/cudatoolkit/generic.nix
```

and adds cudatoolkit version 7

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8641
base-commit: d7869f46ca107535fd6c975b6a4c91537628bfbd
