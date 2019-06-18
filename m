From: "lambdaloop" <lambdaloop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mullvad-vpn: init at 2019.5
Date: Tue, 18 Jun 2019 07:31:49 +0000
Message-ID: <63420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63420
X-GitHub-Login: lambdaloop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

There is no package for the Mullvad VPN client currently. I use this often and perhaps others do as well.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

It mostly fits the CONTRIBUTING document, except that `meta.maintainers` is not set, as I'm not sure what to set it to.

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/63420
base-commit: b6be4a44d89b562aedbf7b9aaeefa130922035e2
