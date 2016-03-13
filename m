From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] Fix ntfy
Date: Sun, 13 Mar 2016 16:54:21 +0000
Message-ID: <13894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13894
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done:
- [x] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- [x] Built on platform(s): Linux
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
###### More

The results of my attempt at fixing `pythonPackages.ntfy`. I'm not a python expert, so beware.
Built both `python2Packages.ntfy` & `python3Packages.ntfy`.

cc ntfy maintainer @kamilchm

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13894
base-commit: f557df6074a8e6f026f97e31875a805dac17324c
