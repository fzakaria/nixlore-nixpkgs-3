From: "yibum" <yibum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] silver-searcher: 0.33.0 -> 1.0.2
Date: Wed, 07 Dec 2016 06:37:51 +0000
Message-ID: <20966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20966
X-GitHub-Login: yibum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Update silver-searcher to the last version (1.0.2)

###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
cc @jagajaga @madjar

---
GitHub: https://github.com/NixOS/nixpkgs/pull/20966
base-commit: 583e5cfa0d7c9f5e9b0239425e355cc190c30bc2
