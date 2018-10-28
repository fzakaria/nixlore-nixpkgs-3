From: "jD91mZM2" <jD91mZM2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] powerline-rs: 0.1.8 -> 0.1.9
Date: Sun, 28 Oct 2018 13:38:29 +0000
Message-ID: <49344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49344
X-GitHub-Login: jD91mZM2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

Note: Due to the latest rust derivation not yet being binary cached, I wrote this change based on the 18.09 tag and then cherry picked. I hope this won't cause any issues with sha256 hashes or anything.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/49344
base-commit: de8f3b422aa390bb15900e482cef1a3ee227f3e5
