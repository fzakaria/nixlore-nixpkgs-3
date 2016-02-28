From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tint2: 0.12 -> 0.12.7
Date: Sun, 28 Feb 2016 12:38:38 +0000
Message-ID: <13541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13541
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done:
- [ ] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- [ ] Built on platform(s): NixOS
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
###### More
- [ ] New home page on gitlab.
- [ ] Two new dependencies: `librsvg`, `libstartup_notification`.
- [ ] Use `fetchFromGitLab`
- [ ] Enabled `tint2conf`

cc @bjornfor

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13541
base-commit: 397a0db028116a17036ff78f7b4aa8f020f42405
