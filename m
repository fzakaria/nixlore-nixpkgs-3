From: "ltavard" <ltavard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] Cdo: init at 1.7.2
Date: Mon, 06 Feb 2017 15:02:35 +0000
Message-ID: <22496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22496
X-GitHub-Login: ltavard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
CDO is a collection of command line Operators to manipulate and analyse Climate and NWP model Data. 
We want to deploy it on our HPC platform.

###### Things done

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [x] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/22496
base-commit: 32e492251b2e4358a459d20ac4e8fdbc5841f112
