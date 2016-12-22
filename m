From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] zfs: 0.6.5.8 -> 0.7.0-rc2
Date: Thu, 22 Dec 2016 14:23:23 +0000
Message-ID: <21359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21359
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Update zfs+spl to version compatible with kernel 4.9

Notes:
  - only non-root ZFS is tested
  - upstream not recommend it to production
  - based on 0.7.0-rc2 tag, +one merged to upstream commit

###### Things done

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/21359
base-commit: 59ca5d213f99d10f9cc187763876b5c4008bac7d
