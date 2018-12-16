From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nextcloud-client: 2.5.0 -> 2.5.1
Date: Sun, 16 Dec 2018 11:47:11 +0000
Message-ID: <52354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52354
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Changelog:
```
Fixup the port in server notification URLs
GUI: let Clang-Tidy modernize nullptr & override usage
Improve the slide show
Libsync: let Clang-Tidy modernize nullptr & override usage 1
SettingsDialog: fix a little glitch in the account tool button size
SettingsDialog: tweak color aware icons
More verbose error and proper app name on configuration read error 1
Fix cmake build using WITH_PROVIDERS=OFF 1
Debian/Ubuntu target repository update 4
Change man page names and contents for nextcloud 1
Share dialog alignment
Fixed typo
Change link to docs for NC 15 1
Do not fetch activities if they are not enabled
Do not read system exclude list if user exclude is present
Fix the activity loop 5
Write the actual folder to the log
Fix appname for Nautilus integration script
```
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/52354
base-commit: b94a62b24eb94aadd7cc529e1d71fee5dd2b2975
