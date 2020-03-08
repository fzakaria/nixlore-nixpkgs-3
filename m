From: "c0deaddict" <c0deaddict@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] sonic-pi: 3.1.0 -> 3.2.0
Date: Sun, 08 Mar 2020 11:20:13 +0000
Message-ID: <82043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82043
X-GitHub-Login: c0deaddict
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

A new version of Sonic Pi has been released. The old version is currently broken because it depends on Ruby 2.4. This new version seems to work with Ruby 2.6.

Should this be merged in 20.03 as well so Sonic Pi can be used with that release?

I would like to become a maintainer of this package. I use it from time to time and am following the updates Sam Aaron (the creator) posts.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/82043
base-commit: 1d924f0354ffb255e79ec2274f8ab72640f93a60
