From: "cmfwyp" <cmfwyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gentium: 1.504 -> 5.000
Date: Wed, 03 Aug 2016 07:07:37 +0000
Message-ID: <17472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17472
X-GitHub-Login: cmfwyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Gentium Plus 5.000 was released in 2014.

The archive now contains a documentation folder with information about OpenType features supported by the font, which I have added to the files to copy to usr/share/doc/.

I have also updated and added some metadata.
###### Things done
- [x] Tested by installing the font and using it
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/17472
base-commit: db064602573ca695cb028763a865b26492d8b4e4
