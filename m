From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] scribusUnstable: init at 2018-10-13
Date: Sat, 06 Oct 2018 22:37:59 +0000
Message-ID: <47987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47987
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

For more than [three years](https://wiki.scribus.net/canvas/1.5.0_Release), Scribus 1.5 has been around as the next major release. E.g. in [Debian](https://packages.debian.org/jessie/scribus-ng), this appears to be available as `scribus-ng`. In general, I'd recommend people learning Scribus to take the 1.5 version.

###### Things done

Packaged Scribus from the most recent svn commit. I'd rather packaged the `1.5.4` release, but they had some compile failure und I failed to cherry-pick the fix. As soon as `1.5.5` comes out, I'd switch to the release to have a definite version.

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/47987
base-commit: 0d7ed1b771600b5fc66ff650dee5a435054a0465
