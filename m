From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] elmPackages.{elm-test,elm-analyse}: elm 0.19.1 updates
Date: Tue, 22 Oct 2019 17:12:18 +0000
Message-ID: <71693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71693
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update elm node based packages after upgrade to 0.19.1 done in https://github.com/NixOS/nixpkgs/pull/71538

Changes:
- elm-test 0.19.1 with elm 0.19.1 compatibility
- elm-analyse 0.16.3 -> 0.16.4 upgrade possible since `node-env.nix` (shared with nodePackages) was updated

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @domenkozar this is hopefully last one from my side for some time.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/71693
base-commit: a51a7187cb2c4c8a0a0f8bf1b90a579c8ef777c7
