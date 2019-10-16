From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] xournalpp: 1.0.12 -> 1.0.15
Date: Wed, 16 Oct 2019 07:34:13 +0000
Message-ID: <71217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71217
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

[Changelog](https://github.com/xournalpp/xournalpp/blob/master/CHANGELOG.md)

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
```sh
$ nix path-info -Sh /nix/store/4fw7drb3amadqlh9khjylwisxsk3cx3f-xournalpp-1.0.12
/nix/store/4fw7drb3amadqlh9khjylwisxsk3cx3f-xournalpp-1.0.12	 217.2M
$ nix path-info -Sh /nix/store/97wyhgp655qgb8bwlsn74i1m7vgiy0ad-xournalpp-1.0.15
/nix/store/97wyhgp655qgb8bwlsn74i1m7vgiy0ad-xournalpp-1.0.15	 189.1M
```
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @andrew-d

---
GitHub: https://github.com/NixOS/nixpkgs/pull/71217
base-commit: b4136a8f5b1d5ee7f841d67917cb0d7f7acf6a5a
