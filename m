From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] texlive: package "mfirstuc"
Date: Mon, 30 May 2016 12:13:59 +0000
Message-ID: <15829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15829
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Closes #15828 
###### Things done

Add the `mfirstuc` package in the texlive distribution.

**This is not well-tested, it fixes my issue but the `doc` and `src` hashes might be wrong as I don't know how to build the appropriate outputs to test them**
- Built on platform(s)
  - [X] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

@vcunat

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15829
base-commit: 4fbafb23957c04dded895a17f052428fa21e51e9
