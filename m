From: "mimame" <mimame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gigedit: 1.1.0 -> 1.1.1
Date: Mon, 16 Sep 2019 19:12:31 +0000
Message-ID: <68934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68934
X-GitHub-Login: mimame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Fix build for ZHF 19.09 edition https://github.com/NixOS/nixpkgs/issues/68361

Remove patch because is already applied in trunk https://svn.linuxsampler.org/cgi-bin/viewvc.cgi/gigedit/trunk/src/gigedit/wrapLabel.cc?view=markup#l67

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [X] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @cillianderoiste

---
GitHub: https://github.com/NixOS/nixpkgs/pull/68934
base-commit: a41a49aa642f4ae4980b07cf4c3e7c5f4c82f88d
