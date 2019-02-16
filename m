From: "geekware" <geekware@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] thinkfan: 0.9.3 -> 1.0.1
Date: Sat, 16 Feb 2019 11:02:42 +0000
Message-ID: <55895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55895
X-GitHub-Login: geekware
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

http://thinkfan.sourceforge.net/ is dead since latest release at 2016-05-05!
Repo https://github.com/vmatare/thinkfan is alive with active development.

As say https://github.com/vmatare/thinkfan/blob/master/README#L66 new version have options USE_NVML, USE_ATASMART, USE_YAML. I could not do the right switches. I would be grateful if someone make it more correctly.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/55895
base-commit: 5e3bdd4242383131f70c2db8207cb46b89fc3071
