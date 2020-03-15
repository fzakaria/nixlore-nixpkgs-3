From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] openorienteering-mapper: 0.9.1 -> 0.9.2
Date: Sun, 15 Mar 2020 07:50:45 +0000
Message-ID: <82639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82639
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
[Changelog](https://github.com/OpenOrienteering/mapper/releases/tag/v0.9.2)

###### Things done
- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
```sh
$ nix path-info -Sh /nix/store/kg90wyw7nb7f58i95028g1fmnbyz515g-OpenOrienteering-Mapper-0.9.1
/nix/store/kg90wyw7nb7f58i95028g1fmnbyz515g-OpenOrienteering-Mapper-0.9.1	708.4M
$ nix path-info -Sh /nix/store/ddvzib8s7sgi0cmpmid01vpfpaxb9dwq-OpenOrienteering-Mapper-0.9.2
/nix/store/ddvzib8s7sgi0cmpmid01vpfpaxb9dwq-OpenOrienteering-Mapper-0.9.2	709.3M
```
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/82639
base-commit: 5fbf8635e3e53720f5883227bbd6d4e1c4f43240
