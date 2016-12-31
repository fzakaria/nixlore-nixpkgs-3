From: "elmarx" <elmarx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vultr: init at 1.12.0
Date: Sat, 31 Dec 2016 15:30:57 +0000
Message-ID: <21551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21551
X-GitHub-Login: elmarx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

vultr is a cli client for the vultr api, i.e. to start/stop VPS instances.

It's the analog to 'doctl'.

This PR adds the 'vultr' to nixpkgs.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/21551
base-commit: 3b754e525fea495e90a9542a41140803214c1fcc
