From: "kosta" <kosta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] brotli: 0.6.0 -> 1.0.1
Date: Mon, 27 Nov 2017 19:19:17 +0000
Message-ID: <32123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32123
X-GitHub-Login: kosta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Update brotli to recent version

###### Things done

- [?] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
    - Reason for ?: I'm not sure if the option was actually used
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [x] other Linux distributions (debian)
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
    -  Command used: `nix-shell -p nox --run "nox-review wip --against c0c503ca685f5a70390c8f2bb850e8b9690fab17"`: 
    *FAILED* with `error: opening file /nix/store/018yrx4ikn233sq0nmvlrdmcjskqsj64-source.drv: No such file or directory` which I cannot trace back to my change...
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/32123
base-commit: 204aa4b0779525513be66147cd1390f84f83806a
