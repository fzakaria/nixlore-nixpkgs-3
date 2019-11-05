From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] arrow-cpp: 0.15.0 -> 0.15.1
Date: Tue, 05 Nov 2019 17:21:55 +0000
Message-ID: <72845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72845
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
noticed @r-ryantm couldn't update it

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @

failures are broken on master
```
[4 built (2 failed), 48 copied (101.5 MiB), 48.1 MiB DL]
error: build of '/nix/store/mc1ir421415ssw0mvsx31nk9mgc7y3vq-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/72845
2 package failed to build:
python37Packages.google_cloud_bigquery python37Packages.ibis-framework

5 package were build:
arrow-cpp python37Packages.awkward python37Packages.pyarrow python37Packages.uproot python37Packages.uproot-methods
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/72845
base-commit: 1eafac2ac66ce63ffc8e29a6b1e846c168ceb39f
