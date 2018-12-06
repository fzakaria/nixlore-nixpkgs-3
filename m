From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tectonic: 0.1.9 -> 0.1.11
Date: Thu, 06 Dec 2018 23:25:58 +0000
Message-ID: <51640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51640
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

- handles unicode filenames correctly (since [0.1.10](https://github.com/tectonic-typesetting/tectonic/blob/v0.1.11/CHANGELOG.md#0110-2018-sep-28))
- switch to hopefully more reliable permantent URL for the default bundle (in [0.1.11](https://github.com/tectonic-typesetting/tectonic/blob/v0.1.11/CHANGELOG.md#0111-2018-nov-5))

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

/cc @lluchs

---
GitHub: https://github.com/NixOS/nixpkgs/pull/51640
base-commit: 3776a9e93d619ea2cff9a29238ff67b1f319f2b3
