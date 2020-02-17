From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/20] Gnome 3.34.4
Date: Mon, 17 Feb 2020 07:45:16 +0000
Message-ID: <80334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80334
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

mutter news:
```

* Handle mode set race conditions more gracefully [Jonas; !1007]
* Fix fallback to GLES2 [Adam; #635]
* Fix interoperation with wl_data_device_manager v1 [Carlos; #965]
* Fix visual glitches with offscreen effects applied [Georges; !992]
* Favor text over images in clipboard manager [Carlos; #919]
* Fixes crashes [Jonas, Carlos; !961, !869]
* Plugged memory leaks [Sebastian, Adam; !1002, !1011]
* Misc. bug fixes [Carlos, Robert, Olivier; !1005, #878, !1031, !1034, !1040]

```
gnome-shell news:
```

* Switch screen-recorder back to VP8 [Björn; #256]



```
epiphany news:
```
 * Changing web app icon in preferences dialog should copy icon (#810, ignapk)
 * Fix new tab page with few items in history (#986)
 * Fix Favorites and Mobile bookmarks not tagged correctly when localized (#1015, Jonathan Kang)
 * Fix password manager user account selector (#1018)
 * Hide view source context menu item when on view source page (#1046)
 * Fix memory corruption in view source mode (#1065)
 * Fix crash when parsing session state (#1092)
 * Fix improper warning when closing multiple tabs (#1093)
 * Fix occasional failure to start up (!537)
 * Fix memory corruption when loading adblock filters
```
###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/80334
base-commit: ed944d4ceeb60a09f607da983e1cd9df73e1c2c6
