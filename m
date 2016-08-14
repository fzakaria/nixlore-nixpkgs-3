From: "michalrus" <michalrus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/1]_guitarix:_0.34.0_=E2=86=92_0.35.1;_add_glib=5Fnetwo?= =?utf-8?q?rking_dep?=
Date: Sun, 14 Aug 2016 22:20:49 +0000
Message-ID: <17740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17740
X-GitHub-Login: michalrus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
1. Version bump.
2. `glib_networking` is needed for downloading presets from withing Guitarix UI. Before, Guitarix would return an “install `glib_networking`” error.
###### Things done
- [x] Tested using sandboxing
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [x] Tested compilation of all pkgs that depend on this change — _none do_
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/17740
base-commit: b5194d7b9ad27b834288585a2a70aba19cea3586
