From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Add autochanger support to bacula-sd & improving the module in general
Date: Fri, 27 Sep 2019 14:40:03 +0000
Message-ID: <69646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69646
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

+ Fixing interrupted descriptions
+ Added more verbose descriptions
+ Added `<literal>`s to the descriptions
+ uniformly reformated descriptions to break at 80 chars

###### Motivation for this change

I'm not satisfied with the current state of the bacula module. I have almost no expertise on nixos modules and my hope is, that this PR motivates others to help improving the module. Also, this may solve https://github.com/NixOS/nixpkgs/issues/65805.

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @bobvanderlinden @ericsagnes @proteansec
Please give feedback and/or suggestions on how to improve this!

---
GitHub: https://github.com/NixOS/nixpkgs/pull/69646
base-commit: 879339018534bad1e11955cc7b51bf9e7a721cd4
