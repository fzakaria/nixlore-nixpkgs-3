From: "Br1ght0ne" <Br1ght0ne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] subfinder: 2018-07-15 -> 2.2.4
Date: Sun, 08 Dec 2019 10:10:29 +0000
Message-ID: <75234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75234
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
https://github.com/projectdiscovery/subfinder/releases/tag/v2.2.2
https://github.com/projectdiscovery/subfinder/releases/tag/v2.2.4

###### Things done

- Changed `owner` from `subfinder` to `projectdiscovery`
- Updated `deps.nix`

---

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
```
/nix/store/h6ab2zxcilm3chd8dhz0x7nd3yxqfs6j-subfinder-git-2018-07-15-bin	  36.7M
/nix/store/820pg6ynzc7rqb9sqyd2annh16vwh21x-subfinder-2.2.2-bin	  39.5M
```
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @fpletz

---
This change is [https://reviewable.io/review_button.svg](https://reviewable.io/reviews/nixos/nixpkgs/75234)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/75234
base-commit: 154f6f1e4370581c5062a98cd96497826c19a115
