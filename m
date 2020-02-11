From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] tdesktop: 1.9.9 -> 1.9.12
Date: Tue, 11 Feb 2020 22:27:26 +0000
Message-ID: <79867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79867
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Status

~~Didn't test the executable yet (can do that tomorrow), but at least the build works.~~ Ran fine so far.

###### Motivation for this change

~~cc @ilya-fedin FYI and it probably makes sense to collaborate on this update due to the two new dependencies (if we plan to package them in Nixpkgs).
I'm a bit low on time and didn't have time to package `mapbox-variant` ([GH](https://github.com/mapbox/variant)) if you want to try packaging it (but I suspect I'll be annoying to get it packaged as it uses a Makefile and some custom hacks that don't make sense for Nixpkgs/packaging) for `kotatogram-desktop` I can wait with this PR.~~
Update: Most likely there won't be a `kotatogram-desktop` release very soon.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/79867
base-commit: 2f618146653ed55632fc2f0c720aec16246cf1a3
