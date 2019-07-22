From: "delan" <delan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fxlinuxprintutil: init at 1.1.1-1
Date: Mon, 22 Jul 2019 07:32:05 +0000
Message-ID: <65250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65250
X-GitHub-Login: delan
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
- [ ] ~~Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))~~
- [ ] ~~Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`~~
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] ~~Ensured that relevant documentation is up to date~~
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

![Screenshot_at_2019-07-22-17-27-09](https://user-images.githubusercontent.com/465303/61614081-35487380-aca6-11e9-9a94-2c3620f7657a.png)
![Screenshot_at_2019-07-22-17-27-31](https://user-images.githubusercontent.com/465303/61614084-37aacd80-aca6-11e9-9415-55612bc06e72.png)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/65250
base-commit: 6bc620a78226c96420fc7b0ae79260c58d534fe0
