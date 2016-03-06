From: "phunehehe" <phunehehe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] archiveopteryx: override specific build settings instead of PREFIX
Date: Sun, 06 Mar 2016 07:53:29 +0000
Message-ID: <13708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13708
X-GitHub-Login: phunehehe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done:
- [x] Tested using sandboxing (`nix-build --option build-use-chroot true`)
- [x] Built on platform(s): Linux
- [x] Tested execution of binary files: `archiveopteryx`, `aox`
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
###### More

Fixes issue #13707

cc @vcunat

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13708
base-commit: 0bf8a1a86df67649893726d50761567121330006
