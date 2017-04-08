From: "dyrnade" <dyrnade@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] chefdk: 0.11.2 -> 1.3.40
Date: Sat, 08 Apr 2017 07:21:07 +0000
Message-ID: <24740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24740
X-GitHub-Login: dyrnade
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

upgraded dependencies for chefdk-1.3.40

###### Motivation for this change

I got errors about ssh while kitchen test because chefdk 0.11.2 ruby version was too old, so i upgraded package. 

###### Things done

- [ ] Tested using sandboxing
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
GitHub: https://github.com/NixOS/nixpkgs/pull/24740
base-commit: efe12d665812e2c5f7c20513a829edff5b8b1977
