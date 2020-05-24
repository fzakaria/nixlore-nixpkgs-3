From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [20.03] prosody: 0.11.3 -> 0.11.5
Date: Sun, 24 May 2020 18:18:45 +0000
Message-ID: <88798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88798
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Backporting  https://github.com/NixOS/nixpkgs/commit/ce2a2afac79052b2d0286ff32996fe2097f0d8bf to 20.03.

Bump prosody to 0.11.5 on 20.03. No breaking change was introduced between 0.11.3 and 0.11.5.

This bump could also help on #72367, see https://github.com/NixOS/nixpkgs/issues/72367#issuecomment-633268907 for more context.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

CC @mmilata @flokli @andir @majewsky

@GrahamcOfBorg test prosody

---
GitHub: https://github.com/NixOS/nixpkgs/pull/88798
base-commit: 81b7dad9c5f742886a4ac9cbc64a3800177866cf
