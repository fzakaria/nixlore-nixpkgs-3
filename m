From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] pythonPackages.dask-*: init
Date: Thu, 13 Sep 2018 20:53:27 +0000
Message-ID: <46627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46627
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Have been doing a lot of work with dask. Wanted to add most used dask modules.

###### Things done

pythonPackages.dask-xgboost: init at 0.1.5
pythonPackages.dask-image: init at 01.1
pythonPackages.slicerator: init at 0.9.8
pythonPackages.pims: init at 0.4.1
pythonPackages.dask-jobqueue: init at 0.4.0
pythonPackages.dask-glm: init at 0.1.0
pythonPackages.dask-ml: init at 0.10.0
pythonPackages.distributed: refactor fix broken build (did not register version properly)

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [X] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/46627
base-commit: 04cba83e7fbbf2f483794618d34b808016d916c4
