From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pythonPackages.secretstorage: drop old dependency
Date: Sun, 19 Apr 2020 17:02:58 +0000
Message-ID: <85571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85571
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
pygobject was an optional dependency at some point but it has been removed and is no longer needed. See https://github.com/NixOS/nixpkgs/issues/80740#issuecomment-615910926.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox
(http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change
- [ ] Tested compilation of all pkgs that depend on this change
- [ ] Tested execution of all binary files
- [x] Determined the impact on package closure size (saves ~500MB!)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/85571
base-commit: d96959a6296b8ff44787236ee4ba138678360543
