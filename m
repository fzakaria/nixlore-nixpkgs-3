From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cmst: 2016.10.03 -> 2017.03.18
Date: Tue, 02 May 2017 11:54:37 +0000
Message-ID: <25436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25436
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Update to the [March 2017 Release](https://github.com/andrew-bibb/cmst/releases/tag/cmst-2017.03.18)

*A few small enhancements and bug fixes:*

- Added Keywords to .desktop files.
- Fixed missing send destination in dbus policy file.
- Fixed segfault where system tray icon could be used uninitialized.
- Disable vpn tab and vpn icon menu if we cannot connect to the connman-vpn daemon.
- Notifications use system theme icons if available.
- New local icon for wifi tab (wifi_tab_state_not_ready).
- Modify cmst.pro for Fedora build.


###### Things done

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/25436
base-commit: de48ca04661117ddd69d563289d146e5097ff7d3
