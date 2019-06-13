From: "pierreis" <pierreis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] fbthrift: init at 2019.06.10.00
Date: Thu, 13 Jun 2019 18:36:06 +0000
Message-ID: <63097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63097
X-GitHub-Login: pierreis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Added Fbthrift library and its dependencies

**New packages**:

1. Fbthrift (v2019.06.10.00)
2. Fizz (v2019.06.10.00)
3. Wangle (v2019.06.10.00)
4. rsocket-cpp (git master)

**Updated packages**

1. Folly (v2019.05.27.00 >> v2019.06.10.00)

**Fixed packages**

1. Fixed fmt cmake manifest generation


###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [X] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Assured whether relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/63097
base-commit: 7815c86c104a99417db844791dcda34fe7a7965f
