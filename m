From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/41] GNOME2 cleanup
Date: Wed, 08 Aug 2018 08:45:12 +0000
Message-ID: <44689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44689
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
* Removing parts of GNOME 2 desktop and replacing them with GNOME Flashback (https://github.com/NixOS/nixpkgs/pull/26528) variants
* Cleaning up old unused tools
    * [x] `appdata-tools` – https://blogs.gnome.org/hughsie/2014/10/30/appdata-tools-is-dead/
    * [ ] `gnome-doc-utils` – https://wiki.gnome.org/Initiatives/GnomeGoals/NewDocumentationInfrastructure
    * [ ] `GConf` – https://wiki.gnome.org/Initiatives/GnomeGoals/GSettingsMigration

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/44689
base-commit: 8c7fa1e836b8929d29c7ec34f968a3eef11e69de
