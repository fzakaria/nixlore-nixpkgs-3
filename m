From: "Minoru" <Minoru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] paratype-pt-sane: s/sane/sans/
Date: Sun, 22 Jan 2017 12:47:00 +0000
Message-ID: <22029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22029
X-GitHub-Login: Minoru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The typo in the name of the package makes it much harder to find.

###### Things done

Is there more extensive documentation on these checks? The info available in this list and in the Nix manual wasn't sufficient for me to perform them. A lot of PRs get merged without any of these boxes checked, though, so I won't explain the troubles I run into unless someone wants me to.

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/22029
base-commit: 6db593164add0146469755025908f0361ae7441e
