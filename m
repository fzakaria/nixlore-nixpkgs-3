From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pango: update sha256 hash
Date: Tue, 29 Oct 2019 13:43:31 +0000
Message-ID: <72251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72251
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Update sha256 hash
```
hash mismatch in fixed-output derivation '/nix/store/bzi4qj6znr9w1a5y5cackqh7an3235a9-490f8979a260c16b1df055eab386345da18a2d54.diff':
  wanted: sha256:001g3anvwghdrn3yfgi8cp64j0n3l0zwgiphc1izqg7zr76s87fk
  got:    sha256:1s0qclbaknkx3dkc3n6mlmx3fnhlr2pkncqjkywprpvahmmypr7k
cannot build derivation '/nix/store/dj1q1lkl4qyfzw93kma7h02w8yykrrir-pango-1.43.0.drv': 1 dependencies couldn't be built
[0 built (1 failed)]
error: build of '/nix/store/dj1q1lkl4qyfzw93kma7h02w8yykrrir-pango-1.43.0.drv' failed


```
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @

---
GitHub: https://github.com/NixOS/nixpkgs/pull/72251
base-commit: 14f812aeef754760e7b1f87f7b7c9a887cbf7765
