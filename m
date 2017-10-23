From: "mimame" <mimame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] shotwell: 0.26.2 -> 0.27.0
Date: Mon, 23 Oct 2017 21:14:38 +0000
Message-ID: <30740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30740
X-GitHub-Login: mimame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Update shotwell to the last version

>
>   * Remove F-Spot import support
>   * Create a commandline utility to test image transformations
>   * Speed up color transformations a bit
>   * Bump GTK+ requirement to 3.18 and remove deprecated functions
>   * Clean-up histogram drawing code
>   * Run thumbnailer with nice 19
>   * Update VAAPI blacklisting for video thumbnailer and new plugin structure
>   * Add configurable image background
>   * Split several dialogs from shotwell.ui file
>   * Move Tumblr to default plugin set
>   * Remove some unnecessary memcpys on import
>   * Add Meson build support
>   * Some more ngettext for plurals
>   * Add --fullscreen/-f option for viewer
>   * Add option to install Ubuntu apport hook
>   * Fix issue when importing to NTFS-backed vboxfs
>   * Fix GSettings schema search path for running out-of-tree
>   * Work around "Camera locked: -53" error on GNOME
> * Fix issue with missing highlight on dnd actions

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/30740
base-commit: 63f7456f6ac63ec03268eb85766153cdb9b6d444
