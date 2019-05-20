From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gnome3.eog: 3.32.1 -> 3.32.2
Date: Mon, 20 May 2019 23:54:19 +0000
Message-ID: <61771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61771
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/eog/blob/3.32.2/NEWS

###### Motivation for this change

###### Things done

- :heavy_check_mark:  Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - :heavy_check_mark:  NixOS
   - :black_square_button: macOS
   - :black_square_button: other Linux distributions
- :black_square_button:  Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- :black_square_button:  Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- :heavy_check_mark:  Tested execution of all binary files (usually in `./result/bin/`)
- :black_square_button: Determined the impact on package closure size (by running `nix path-info -S` before and after)
- :black_square_button: Assured whether relevant documentation is up to date
- :heavy_check_mark:  Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/61771
base-commit: f498dd772a01e0088c85a4580c6233d5f7b26ba6
