From: "jarjee" <jarjee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mongodb-compass: init at 1.13.1
Date: Wed, 09 May 2018 02:34:41 +0000
Message-ID: <40199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40199
X-GitHub-Login: jarjee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Just wanted a nicer way to manipulate and access MongoDB databases. I've played around with it, and everything seems to work.

###### Questions

This technically doesn't fit the **CONTRIBUTING.md** since I haven't put myself as a maintainer, do I add myself to the maintainer-list.nix in this PR?

The package derivation was liberally from the package declaration for **slack**, is there a more general package environment for electron based apps and if not, is it worth making one?

###### Things done

Only added the bare-necessary components to get this running on Linux. There is technically a MacOS version which we could also include in here, but I don't have a mac which I can test on.

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/40199
base-commit: fba7c3adf879d8dffa302c67e133ad67a148301c
