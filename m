From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gpscorrelate: unstable-2019-09-03 -> 2.0
Date: Tue, 29 Oct 2019 16:28:34 +0000
Message-ID: <72259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72259
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

[Changelog](https://github.com/dfandrich/gpscorrelate/blob/master/RELEASES)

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
$ nix path-info -Sh /nix/store/ca5dng8bln6sji68isnw2ip93smgr5qs-gpscorrelate-unstable-2019-09-03
/nix/store/ca5dng8bln6sji68isnw2ip93smgr5qs-gpscorrelate-unstable-2019-09-03	 147.9M
$ nix path-info -Sh /nix/store/3x56qy1vg8wwidiacx7y4cdphynwjg0d-gpscorrelate-2.0
/nix/store/3x56qy1vg8wwidiacx7y4cdphynwjg0d-gpscorrelate-2.0	 148.4M
```
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/72259
base-commit: 05a4237301b625e5807ed5e7f871e3addbec525d
