From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] Update a few mate packages
Date: Mon, 30 Sep 2019 10:28:53 +0000
Message-ID: <70052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70052
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Update some mate packages to the latest stable release.

mate.mate-common: 1.22.0 -> [1.22.2](https://github.com/mate-desktop/mate-common/releases/tag/v1.22.2)
mate.mate-utils: 1.22.1 -> [1.22.2](https://github.com/mate-desktop/mate-utils/releases/tag/v1.22.2)
mate.mozo: 1.22.1 -> [1.22.2](https://github.com/mate-desktop/mozo/releases/tag/v1.22.2)
mate.pluma: 1.22.1 -> [1.22.2](https://github.com/mate-desktop/pluma/releases/tag/v1.22.2)
mate.python-caja: 1.22.0 -> [1.22.1](https://github.com/mate-desktop/python-caja/releases/tag/v1.22.1)

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/70052
base-commit: b443d2cd66588cb639a509e97db844259374c9b6
