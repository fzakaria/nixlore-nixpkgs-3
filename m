From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] font-manager: init at git-2016-03-02
Date: Fri, 04 Mar 2016 09:52:14 +0000
Message-ID: <13669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13669
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done:
- [ ] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- [ ] Built on platform(s): Linux
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
###### More
- [ ] The git version is being used because the binary built from the released version is causing segmentation faults on my system. The git version also has more features.
- [ ] Two binaries are installed: the main application `bin/font-manager`, which is working, and `libexec/font-manager/font-viewer`, which causes segmentation faults on my system. Maybe the second can be removed from the installation.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13669
base-commit: def18c2408809a6859ef37bf649bef560c75ae6e
