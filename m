From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/15] Update php packages
Date: Fri, 22 Nov 2019 10:16:18 +0000
Message-ID: <73908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73908
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Update php:
 - 7.2 to 7.2.25
 - 7.3 to 7.3.12

Update phpPackages:
- ast to 1.0.5
- composer to 1.9.1
- memcached to 3.1.5
- mongodb to 1.6.1
- php-cs-fixer to 2.16.1
- phpcbf to 3.5.3
- phpcs to 3.5.3
- phpstan to 0.12.0
- protobuf to 3.11.1
- psalm to 3.7.2
- psysh to 0.9.12
- redis to 5.1.1
- xdebug to 2.8.1

cc @etu @aanderse

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @

---
GitHub: https://github.com/NixOS/nixpkgs/pull/73908
base-commit: 81b0a20dfaa4a91b4951f037a6b577f90d8339f0
