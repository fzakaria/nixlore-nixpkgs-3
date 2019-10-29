From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gpxsee: 7.15 -> 7.16
Date: Tue, 29 Oct 2019 09:16:42 +0000
Message-ID: <72230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72230
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

[Changelog](https://build.opensuse.org/package/view_file/home:tumic:GPXSee/gpxsee/gpxsee.changes):
>   * Added support for Garmin GPI files.
>   * Hyperlink + copy&paste enabled tool tips.
>   * Various minor bug fixes in data loading.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
```sh
$ nix path-info -Sh /nix/store/9ycbnk607va99iyq47h7c55f0hsf39zd-gpxsee-7.15
/nix/store/9ycbnk607va99iyq47h7c55f0hsf39zd-gpxsee-7.15	 263.7M
$ nix path-info -Sh /nix/store/bpcsax7j0dsx82bbkqw65gfi3fjzwflp-gpxsee-7.16
/nix/store/bpcsax7j0dsx82bbkqw65gfi3fjzwflp-gpxsee-7.16	 263.7M
```
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @womfoo

---
GitHub: https://github.com/NixOS/nixpkgs/pull/72230
base-commit: eabf213cf144b3ce9274411feb3393cdac3b6020
