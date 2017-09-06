From: "polendri" <polendri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] skanlite: init at 2.0.1
Date: Wed, 06 Sep 2017 22:30:52 +0000
Message-ID: <29060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29060
X-GitHub-Login: polendri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Adding skanlite, a popular KDE application

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Things remaining

I'm travelling right now and I don't have a scanner available, which means I can't really test the application apart from confirming that it launches. Could someone with a scanner check this out and try it?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/29060
base-commit: 3ba2095a42af1caa2b9a22cd2d3a0b24f72ccda8
