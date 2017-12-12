From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/39] [WIP] oslo-config: 4.13.2 -> 5.1.0
Date: Tue, 12 Dec 2017 15:17:41 +0000
Message-ID: <32602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32602
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

bump oslo-config to 5.1.0 and enable tests 💯 

For enabling tests i had to bump:
* reno: 2.3.2 -> 2.6.0 
* bandit: 0.16.0 -> 1.4.0
* openstackdocstheme: init at 1.17.0
* pyasn1-modules: 0.1.5 -> 0.2.1 
* ldappool: 1.0 -> 2.1.0 
* pythonPackages.ldap: 2.4.45 -> 3.0.0b2

Waiting for @GrahamcOfBorg :3
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [NA] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/32602
base-commit: 0be3f2cdd8fdad523e756b6899b0119fa43277af
