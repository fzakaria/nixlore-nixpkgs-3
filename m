From: "timothee-haudebourg" <timothee-haudebourg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Renoise version 3.2.0
Date: Sun, 06 Oct 2019 18:08:00 +0000
Message-ID: <70534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70534
X-GitHub-Login: timothee-haudebourg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

renoise: 3.1.0 -> 3.2.0

###### Motivation for this change

New version of Renoise. Previous version is not even downloadable anymore, which makes this derivation fail (until now). Also, 32-bits platform is not supported by Renoise anymore.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested execution of the Demo version.
- [ ] Tested execution of the Full version (I don't own the Full version). However nothing should have changed since 3.1.0.
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

There are no maintainers, and I don't intend to become one until I buy the full version of Renoise.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/70534
base-commit: d9b1cb289651718ac137b0587c6aef5bdd40c8cf
