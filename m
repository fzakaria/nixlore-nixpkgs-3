From: "contrun" <contrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] keepassxc: add additional cmake options
Date: Sat, 09 Nov 2019 04:42:52 +0000
Message-ID: <73092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73092
X-GitHub-Login: contrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @jonafato

This patch adds support for touchid on macos and libsecret support on linux. The flags are taken from [here](https://github.com/keepassxreboot/keepassxc/blob/develop/INSTALL.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/73092
base-commit: 2991ba6462aa9c3e05096f522e4af4cfc6bd9239
