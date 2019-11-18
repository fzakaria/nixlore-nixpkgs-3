From: "willghatch" <willghatch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] endless-sky: 0.9.8 -> 0.9.10
Date: Mon, 18 Nov 2019 22:23:04 +0000
Message-ID: <73719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73719
X-GitHub-Login: willghatch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
New upstream release

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [?] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`

I ran that command inside my working git repo with the updated package definition.  It said it “No diff detected”.  I'm really not sure how that review tool is supposed to be run.  Is that what I'm supposed to do, or is it something completely different?  At any rate, I don't think any other package depends on endless-sky, but I'm not really sure how to verify that.

- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @lheckemann

---
GitHub: https://github.com/NixOS/nixpkgs/pull/73719
base-commit: f89fff0154424a48234b3c5f9843a68fffbb00eb
