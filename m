From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/19] xcbuild: add wrapper
Date: Mon, 27 Jun 2016 01:44:09 +0000
Message-ID: <16540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16540
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This is going to turn into a pull request for adding "xcbuild" which is an open source Xcode-compatible build tool. Hopefully, we can trick it into accepting our "stdenv" instead of the Mac SDK.
###### Things done
- Built on platform(s)
  - [x] NixOS
  - [x] OS X
  - [x] Linux
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
## TODO
- [x] remove impurities
- [x] get some package to build with xcbuild
- [x] document xcbuild wrapper functionality and usage
## Moving packages to "xcbuild"
- [ ] pinentry-mac (needs storyboard tool)
- [ ] retroarch (needs storyboard tool)
- [ ] macvim (needs perl 5.16)
- [x] contacts
- [ ] chuck
- [ ] xcodeenv?
## New packages
- [x] adv_cmds (not pkill)
- [x] basic_cmds
- [ ] bootstrap_cmds
- [x] developer_cmds
- [ ] diskdev_cmds
- [ ] doc_cmds
- [ ] file_cmds
- [x] network_cmds (not spray, rtadvd)
- [ ] mail_cmds
- [ ] misc_cmds
- [ ] system_cmds

---
GitHub: https://github.com/NixOS/nixpkgs/pull/16540
base-commit: d9e63424b7a81966b9fd768c37b928617f3be62f
