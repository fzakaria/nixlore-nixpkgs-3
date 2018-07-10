From: "leviking" <leviking@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] logmein-hamachi 2.1.0.174 -> 2.1.0.198
Date: Tue, 10 Jul 2018 19:33:05 +0000
Message-ID: <43301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43301
X-GitHub-Login: leviking
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Hamachi service dies on login due to incompatible Linux version, as per Hamachi forums, I downloaded a newer version.

###### Things done
Just incremented version number to newest version and installed on my machine (with updating the hash)

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/43301
base-commit: 46cbd442e1f0cb7e07b22f50e74a1310c5885c39
