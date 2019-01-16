From: "kirikaza" <kirikaza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] moolticute: init at 0.30.8
Date: Wed, 16 Jan 2019 19:20:17 +0000
Message-ID: <54090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54090
X-GitHub-Login: kirikaza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
I need Moolticute (https://github.com/mooltipass/moolticute/) on my laptop since I have Mooltipass device. I hope there are other people with Mooltipass and NixOS -- and they could use it :)

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS  _(there is an official dmg for macOS)_
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"` _(no more packages depend on this change)_
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
- [x] Tested udev rules and communication with Mooltipass device (saving and loading secrets)
---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/54090
base-commit: 4a11ce7f261396d06a92b76df702b16dc01b81ca
