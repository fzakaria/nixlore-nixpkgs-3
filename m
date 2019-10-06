From: "samdoshi" <samdoshi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] zathura 0.4.3 > 0.4.4 (and girara 0.3.2 -> 0.3.3)
Date: Sun, 06 Oct 2019 15:01:43 +0000
Message-ID: <70530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70530
X-GitHub-Login: samdoshi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

##### Motivation for this change

Update `zathura` to 0.4.4 as well `girara` to 0.3.3 (it's a required update for `zathura`).

Updated the source URLs and homepages to use https://git.pwmt.org/pwmt as https://pwmt.org is down (and AFAIK has been for a while).

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @globin

---
GitHub: https://github.com/NixOS/nixpkgs/pull/70530
base-commit: 71ef79dd38d99fb18404400754edf52e42c9711b
