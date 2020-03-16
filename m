From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] elmPackages.elm-instrument: Init at 0.0.7
Date: Mon, 16 Mar 2020 19:15:31 +0000
Message-ID: <82746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82746
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Init [elm-instrument](https://github.com/zwilias/elm-instrument/pull/3)

* This package is not that useful on its own but it's a first logical step for packaging [elm-coverage](https://github.com/zwilias/elm-coverage)
* [PR to upstream](https://github.com/zwilias/elm-instrument/pull/3) we're currently using as a patch

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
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

cc @domenkozar this is part 1/2 of bringing elm-coverage in. I think doing it one by one will result in clearer diff in PRs. Alternatively I can continue on node.js side within this PR.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/82746
base-commit: 656e96b4bcd0b3970398e968c6d74441c0d478b0
