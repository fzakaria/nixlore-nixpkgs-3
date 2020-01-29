From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lego: 3.2.0 -> 3.3.0
Date: Wed, 29 Jan 2020 21:52:45 +0000
Message-ID: <78784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78784
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

/nix/store/p8z4kjs3waay6rr3bir5zjrgp6hlphd2-lego-3.2.0	  65.4M
/nix/store/4681rzvznazdximpasasp67rm3kwn0nv-lego-3.3.0	  65.5M

With `ldflags`, lego will show the right version with `-v`.

I was inspired by:
https://github.com/NixOS/nixpkgs/blob/274d02e4776d0b8b1884b57e7e6454223a9abb13/pkgs/development/tools/misc/mkcert/default.nix#L17-L20

---
GitHub: https://github.com/NixOS/nixpkgs/pull/78784
base-commit: 85a9743f135b3687281efc5881baaab8ca2a8e09
