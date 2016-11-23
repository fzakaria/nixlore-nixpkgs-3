From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] hexRegistrySnapshot: d58a937 -> e88db1f
Date: Wed, 23 Nov 2016 22:24:47 +0000
Message-ID: <20663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20663
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

*Depends on erlang-nix/hex-pm-registry-snapshots#2.*

**Update**: https://github.com/erlang-nix/hex-pm-registry-snapshots/pull/2 has been merged.

- [x] Update to depend on https://github.com/erlang-nix/hex-pm-registry-snapshots/commit/e5e494acc046877c1b4dc96f3fcbcf74ca1740cc instead

###### Motivation for this change

The previous version is several months old.

/cc @ericbmerritt @gleber

###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] ~~Tested execution of all binary files (usually in `./result/bin/`)~~
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/20663
base-commit: 8f63cc6d2523558cb670704057c5756603bab7a7
