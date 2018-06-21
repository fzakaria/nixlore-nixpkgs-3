From: "goertzenator" <goertzenator@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] add erlang-21.0
Date: Thu, 21 Jun 2018 14:50:16 +0000
Message-ID: <42329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42329
X-GitHub-Login: goertzenator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
A new major revision of Erlang OTP was recently released (21).

The PR adds package `erlangR21`.  The default `erlang` remains as `erlangR19`.  There are no packages that depend on `erlangR21` at this moment.

I used this build for some development on [erlang_nif-sys](https://github.com/goertzenator/erlang_nif-sys).  I had no issues.
###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/42329
base-commit: 3813d5dcec27eeb85fd300a18e5342a7e4bf7af3
