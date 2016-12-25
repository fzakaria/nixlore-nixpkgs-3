From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/88] [WIP] NixOS integration of nixpart
Date: Sun, 25 Dec 2016 06:09:51 +0000
Message-ID: <21403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21403
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## WIP branch of upcoming `nixpart` integration into NixOS

Storage configuration is done like this:

https://github.com/aszlig/nixpart/wiki/Device-tree-representation

Todo list until the first merge to master:

 * [x] Fully package latest blivet release.
 * [x] Fix up NixOS tests of blivet.
 * [x] Rewrite [nixpart](https://github.com/aszlig/nixpart) with new blivet API.
 * [x] Support disk device matchers in nixpart.
 * [x] Support mounting in nixpart.
 * [ ] Refactor building the device tree.
 * [ ] (Re)write NixOS storage tests.
 * [ ] Mark `storage.*` options experimental.
 * [ ] Add an experimental NixOS installer CD with nixpart.
 * [ ] Write thorough documentation with examples on how to use this for installing NixOS.

This is part 1 of 2 of #2079 (`nixos-assimilate`).

Test jobset: https://headcounter.org/hydra/jobset/aszlig/nixpart

---
GitHub: https://github.com/NixOS/nixpkgs/pull/21403
base-commit: 88c16a63c6e4355f1e7f78e1727f19a1c8eabee0
