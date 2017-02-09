From: "stesie" <stesie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tomboy: init at 1.15.7
Date: Thu, 09 Feb 2017 13:20:15 +0000
Message-ID: <22589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22589
X-GitHub-Login: stesie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I was missing Tomboy from nix repo, hence adding it, as it is a useful note-taking application that allows for note formatting and synchronization.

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
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

I declared it `platforms = platforms.linux` instead of maybe all; as it is based on mono it theoretically should work fine on e.g. macOS, but I don't have the hardware at hand, so cannot test...

---
GitHub: https://github.com/NixOS/nixpkgs/pull/22589
base-commit: 10eb16038c8200faebc1b16560ef61a863cd958a
