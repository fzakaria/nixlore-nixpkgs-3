From: "shanemikel" <shanemikel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] htmldoc: add darwin support
Date: Sun, 19 Mar 2017 04:49:51 +0000
Message-ID: <24050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24050
X-GitHub-Login: shanemikel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also added a long description and updated the homepage to point to
the author’s new github.io site.

Please be patient as the first attempt at contributing packaging for Nixpkgs.

###### Things done

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [x] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/24050
base-commit: 0f4d515834ca8639daeab1982341d465e5778118
