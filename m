From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nginx-sso: 0.23.0 -> 0.24.0
Date: Wed, 15 Jan 2020 04:52:20 +0000
Message-ID: <77720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77720
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
update

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

$ nix path-info -h -S /nix/store/c453nh6l0pirs92q416n1ll4dgww5gh5-nginx-sso-0.23.0-bin
/nix/store/c453nh6l0pirs92q416n1ll4dgww5gh5-nginx-sso-0.23.0-bin	  48.9M

$ nix path-info -h -S /nix/store/6d7js59m1hhn2v2zvn0h8aix3qlx3v9y-nginx-sso-0.24.0-bin
/nix/store/6d7js59m1hhn2v2zvn0h8aix3qlx3v9y-nginx-sso-0.24.0-bin	  48.9M

---
GitHub: https://github.com/NixOS/nixpkgs/pull/77720
base-commit: 6f545410b593a0d1b78806aa878f95ee3f3d4a4a
