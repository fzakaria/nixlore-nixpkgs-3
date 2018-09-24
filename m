From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] shades-of-gray-theme: init at 1.1.1
Date: Mon, 24 Sep 2018 16:10:39 +0000
Message-ID: <47280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47280
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Add [Shades-of-gray](https://github.com/WernerFP/Shades-of-gray-theme) theme.

See also https://www.opendesktop.org/p/1244058/.

It is a flat dark GTK-theme with ergonomic contrasts. It supports Gnome, Cinnamon, Xfce4, Mate and Openbox. Theme customizations for Firefox, Thunderbird and Inkscape are additionally included. Shades-of-gray is available in seven color variants:
- Gray
- Arch
- Cerulean
- Firebrick
- Harvest
- Orient
- Patina

![preview_01](https://user-images.githubusercontent.com/1217934/45964083-29930e80-bffb-11e8-9016-5aded474641e.png)

![251b3d4ed61bc234d76fc3a168ddf79939fb](https://user-images.githubusercontent.com/1217934/45964026-01a3ab00-bffb-11e8-8978-c7f453b1a4ba.png)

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
GitHub: https://github.com/NixOS/nixpkgs/pull/47280
base-commit: 24c58bd1cce6f2e8c15ec1f08537a6572dfc3c23
