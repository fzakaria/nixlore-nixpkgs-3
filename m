From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] opera: 48.0.2685.52 -> 50.0.2762.45
Date: Sat, 06 Jan 2018 18:05:14 +0000
Message-ID: <33530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33530
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Update to latest stable.

Determining what exactly *is* the "latest stable" Opera is a bit non-obvious,
but this the version they offered when I attempted to download it manually.

Interestingly '50' isn't in the [version history](http://www.opera.com/docs/history/) yet.

But it has 'stable' in the URL ;) and the beta version it gives you is different anyway.

Related: http://blogs.opera.com/desktop/2018/01/opera-50-introduces-anti-bitcoin-mining-tool/

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

I don't use opera normally, but it launches and I was able to visit pages and play youtube videos, so seems fine :).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/33530
base-commit: f95d92ee96a837d081a131d9666ddbd1a6967676
