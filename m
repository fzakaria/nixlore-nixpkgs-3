From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Add documentation about writing NixOS documentation
Date: Tue, 09 Aug 2016 20:39:23 +0000
Message-ID: <17622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17622
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
1. I worked out how to validate Docbook 5 XML in Emacs.
2. There are a few practical points about editing the NixOS manual which should be documented.

/cc @DamienCassou @edolstra 
###### Things done
- [X] Tested build with `nix-build nixos/release.nix -A manual.x86_64-linux`
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/17622
base-commit: 2b0eace6cf021eed7123fb828483a00c95796829
