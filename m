From: "lprndn" <lprndn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] luakit: init at 2018.08.10
Date: Sun, 18 Mar 2018 11:50:27 +0000
Message-ID: <37312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37312
X-GitHub-Login: lprndn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Since the package removal #23205 there has been two releases. Switching to a newer version of webkitgtk.
Most alternatives in nixpkgs seem to still use webkitgtk2.4.

###### Things done
It's based on the previous definition of luakit. It builds and I used it without troubles during the past 24h.
Still, some parts of nixpkgs are still a mystery to me so a review would be very welcome. (wrappers and gstreamer for example).

@matthiasbeyer , as previous maintainer, maybe you are still interested.

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/37312
base-commit: 2859483fe952adf3fca90ae6615fec90ef955b4f
