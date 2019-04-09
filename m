From: "vdemeester" <vdemeester@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [18.09] containerd: 1.1.2 -> 1.1.7
Date: Tue, 09 Apr 2019 18:22:14 +0000
Message-ID: <59224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59224
X-GitHub-Login: vdemeester
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Bump a few security fix version :sweat_smile: See release notes for all:
- [1.1.3 release notes](https://github.com/containerd/containerd/releases/tag/v1.1.3)
- [1.1.4 release notes](https://github.com/containerd/containerd/releases/tag/v1.1.4)
- [1.1.5 release notes](https://github.com/containerd/containerd/releases/tag/v1.1.5)
- [1.1.6 release notes](https://github.com/containerd/containerd/releases/tag/v1.1.6)
- [1.1.7 release notes](https://github.com/containerd/containerd/releases/tag/v1.1.7)

cc @offlinehacker @grahamc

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
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/59224
base-commit: a5ed21434da979f12ae5feaebc33b45cf2ea71eb
