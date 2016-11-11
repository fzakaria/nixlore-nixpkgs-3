From: "KoviRobi" <KoviRobi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python-plover: 3.0.0 -> 3.1.0
Date: Fri, 11 Nov 2016 08:35:48 +0000
Message-ID: <20337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20337
X-GitHub-Login: KoviRobi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

New plover release, see the [Plover Google Group](https://groups.google.com/forum/#!topic/ploversteno/gOiuDbQHR_I) for more details.

Also, I was wondering since this is an application, rather than a library (is package pythonspeak for library?), should it be in its own place rather than python-packages.nix? I was looking at [Nixpkgs manual 8.10.2.2.](https://nixos.org/nixpkgs/manual/#building-packages-and-applications).

###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [x] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/20337
base-commit: ca9ab3bfe1acb8177e1084008c4d92c0f9494e3d
