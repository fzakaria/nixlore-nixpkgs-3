From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] openorienteering-mapper: 0.8.4 -> 0.9.0
Date: Wed, 23 Oct 2019 18:18:22 +0000
Message-ID: <71845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71845
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

[Changelog](https://github.com/OpenOrienteering/mapper/releases/tag/v0.9.0)

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
```sh
$ nix path-info -Sh /nix/store/hn68ndkg7c97402w09953h3nrlf69wfn-OpenOrienteering-Mapper-0.8.4
/nix/store/hn68ndkg7c97402w09953h3nrlf69wfn-OpenOrienteering-Mapper-0.8.4	 658.7M
$ nix path-info -Sh /nix/store/nfcch1fr26l3jdf24pc3cb8iijgfxjac-OpenOrienteering-Mapper-0.9.0
/nix/store/nfcch1fr26l3jdf24pc3cb8iijgfxjac-OpenOrienteering-Mapper-0.9.0	 662.9M
```
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @mpickering

---
GitHub: https://github.com/NixOS/nixpkgs/pull/71845
base-commit: 6445a7cf7d471e8629011b53d8a4a6999e68f7cc
