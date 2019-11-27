From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] hugo: 0.58.3 -> 0.60.0
Date: Wed, 27 Nov 2019 12:05:53 +0000
Message-ID: <74324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74324
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
[Hugo 0.60.0: Now CommonMark Compliant!](https://gohugo.io/news/0.60.0-relnotes/)

###### Things done
- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
```sh
$ nix path-info -Sh /nix/store/ry70xm39dnpgwyxbn6bygrwi2yva2hsc-hugo-0.58.3
/nix/store/ry70xm39dnpgwyxbn6bygrwi2yva2hsc-hugo-0.58.3	  75.2M
$ nix path-info -Sh /nix/store/fwp0mzgdpap9v3av9il7j16s0ivc7cmk-hugo-0.60.0
/nix/store/fwp0mzgdpap9v3av9il7j16s0ivc7cmk-hugo-0.60.0	  82.0M
```
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @schneefux

---
GitHub: https://github.com/NixOS/nixpkgs/pull/74324
base-commit: 9ecb2c4f721b5e613ae2660c331a727df7d9ba67
