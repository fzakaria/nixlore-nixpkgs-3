From: "ScarletHg" <ScarletHg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] get_iplayer: 2.99 -> 3.24
Date: Sun, 29 Dec 2019 18:21:12 +0000
Message-ID: <76650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76650
X-GitHub-Login: ScarletHg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Updates `get_iplayer` to 3.24. Required to download from the current version of BBC iPlayer.

`LWPProtocolHttps` appears to now be required to support HTTPS, which was required to download TV programs in my testing.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

[None listed until I added myself]

---
GitHub: https://github.com/NixOS/nixpkgs/pull/76650
base-commit: 1736affb91d60ca49952c68821d8f6f06078f4f5
