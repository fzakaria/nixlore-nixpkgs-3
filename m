From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/9] Updates for some of my packages
Date: Wed, 15 Feb 2017 13:31:18 +0000
Message-ID: <22828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22828
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Thanks to @moretea for his awesome nix script: https://gist.github.com/moretea/a28f0fa2afe99fc6cd026ac56460bf84 I can quickly find all packages I maintain and provide updates.

This is such a batch of updates for the packages I maintain and where updates are available.

###### Things done

- [X] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [X] NixOS (excluding `sqlitebrowser`)
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Feel free to request changes, of course.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/22828
base-commit: 13a1d38f55829f10db31198ea1923d5168a3043c
