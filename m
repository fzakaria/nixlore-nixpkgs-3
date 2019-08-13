From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] autogen: fix build reproducibility issues
Date: Tue, 13 Aug 2019 04:57:08 +0000
Message-ID: <66552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66552
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
https://r13y.com/diff/2d1d9ebcbadce93e8dc711b4519442c992003b68ab1ad8445a425ea7dd7bf1e2-dd2c04513f0896c22e745c5368ff35cf0bdd607c121e9821958676305d59617a.html

Note: patch not sent upstream -- I see "GNU", I don't bother. I have no interest in signing the GNU CLA or figuring out the most likely convoluted process involved in submitting a 2 lines patch ¯\\\_(ツ)\_/¯ @brkorb fyi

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
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @grahamc (let me know if you'd rather not be cc'd on these -- since you maintain r13y.com I assume you have an interest in these changes)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/66552
base-commit: ba3196ee9a47b042a002e039f56e0d7c5519700d
