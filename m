From: "andsild" <andsild@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] slock: added documentation to nixpkgs manual
Date: Thu, 23 Feb 2017 16:05:23 +0000
Message-ID: <23112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23112
X-GitHub-Login: andsild
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Since `security.setuidPrograms` is deprecated, the wiki should be updated.
Slock wiki issue: https://github.com/NixOS/nixpkgs/issues/13286
Old wiki entry (which I mostly copied) https://nixos.org/wiki/Slock

###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/23112
base-commit: d508ef88f7043e98dd0893a27c2cf03ee7804659
