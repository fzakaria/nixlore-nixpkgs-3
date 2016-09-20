From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] firefox-bin: 48.0.2 -> 49.0
Date: Tue, 20 Sep 2016 23:51:43 +0000
Message-ID: <18799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18799
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
- Various security fixes
- Updated Firefox Login Manager to allow HTTPS pages to use saved HTTP logins.
- Added features to Reader Mode that make it easier on the eyes and the ears
- Improved video performance for users on systems that support SSSE3 without hardware acceleration
- Removed Firefox Hello
- Other improvements

https://www.mozilla.org/en-US/firefox/49.0/releasenotes/
###### Things done
- [X] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [X] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/18799
base-commit: 1cb54e39f0a8cf0eaccbbf9d5a849a3b7a4e04c8
