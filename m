From: "kamilchm" <kamilchm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vimPlugins: youcompleteme FIX #14006 No rule to make target 'ycm_support_libs'
Date: Sat, 19 Mar 2016 10:15:09 +0000
Message-ID: <14044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14044
X-GitHub-Login: kamilchm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done:
- [x] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
###### More

Fixes issue #14006 

https://github.com/Valloric/ycmd/commit/599de71575d542d4fc5c33344c65b3931e4d7ed2#diff-6725b893dfc969abac4f4ee39a3a317f

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14044
base-commit: 6757b9148974b8ccf9a97b3f951a3058bcdc2a13
