From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] openorienteering-mapper: 0.9.0 -> 0.9.1
Date: Thu, 05 Dec 2019 08:00:53 +0000
Message-ID: <75036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75036
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
[Changelog](https://github.com/OpenOrienteering/mapper/releases/tag/v0.9.1)

###### Things done
- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [x] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
```sh
$ nix path-info -Sh /nix/store/9ggwghaaxisd3cjk4iniwrmjdkq1paxj-OpenOrienteering-Mapper-0.9.0
/nix/store/9ggwghaaxisd3cjk4iniwrmjdkq1paxj-OpenOrienteering-Mapper-0.9.0	 663.9M
$ nix path-info -Sh /nix/store/kdx140kwf9xx7hkzd1502sqk025y69if-OpenOrienteering-Mapper-0.9.1
/nix/store/kdx140kwf9xx7hkzd1502sqk025y69if-OpenOrienteering-Mapper-0.9.1	 664.4M
```
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @mpickering

---
GitHub: https://github.com/NixOS/nixpkgs/pull/75036
base-commit: 1451a52a38f2dda459647a5c2628e7c28e17c4dc
