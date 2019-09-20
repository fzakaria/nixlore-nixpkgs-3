From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] starship: 0.17.0 -> 0.18.0
Date: Fri, 20 Sep 2019 20:27:33 +0000
Message-ID: <69164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69164
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

nix path-info -S /nix/store/330r48k36kxzggcdlk10qj3xa9986yb1-starship-0.17.0
/nix/store/330r48k36kxzggcdlk10qj3xa9986yb1-starship-0.17.0	   32152272

nix path-info -S /nix/store/kh5wm43v1747kmz2xjmhvpvpjgpxj58z-starship-0.18.0
/nix/store/kh5wm43v1747kmz2xjmhvpvpjgpxj58z-starship-0.18.0	   32217304

openssl is no longuer needed

---
GitHub: https://github.com/NixOS/nixpkgs/pull/69164
base-commit: 6e4ed2ed0b116adaedeb71d3c9824e89d827dd60
