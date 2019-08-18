From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] gitkraken: 6.1.1 -> 6.1.3
Date: Sun, 18 Aug 2019 02:21:33 +0000
Message-ID: <66810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66810
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
https://support.gitkraken.com/release-notes/current/#version-613

###### Closure size:
```
/nix/store/xq2lydbi27gglbrx2lw1vnlal5a6ydzz-gitkraken-6.1.1       817219640
/nix/store/jbmgyz55zfbf9zc8my7np6gm3s8vgiqg-gitkraken-6.1.3       695967664
```
###### Notes:
- Tested a bit, made some changes and commits, pushed, etc. from the client.

###### Things done
- Bump to 6.1.3
- Remove gnome2 (#39976)
- Add evanjs to maintainers

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @xNWDD

---
GitHub: https://github.com/NixOS/nixpkgs/pull/66810
base-commit: 49ade7371cb4b4b16a8b29aaeb94efc1804c242b
