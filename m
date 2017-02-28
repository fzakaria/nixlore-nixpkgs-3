From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] arx-libertatis: 2016-07-27 -> 2017-02-26
Date: Tue, 28 Feb 2017 21:59:10 +0000
Message-ID: <23298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23298
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
#23253 This update should fix the build failure on i686-linux.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [x] Tested compilation of all pkgs that depend on this change (none)
- [x] Tested execution of all binary files (also cast a couple spells around)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
I tested the build with `--argstr system i686-linux` because I don't have a 32bit system, is it ok?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/23298
base-commit: 61785c55319dbb1d3af1f2d362d028f6814570af
