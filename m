From: "michalrus" <michalrus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] intero-nix-shim: init at 0.1.0
Date: Wed, 12 Apr 2017 19:41:10 +0000
Message-ID: <24853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24853
X-GitHub-Login: michalrus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Currently, there is no way to use Intero (Haskell IDE in Emacs) with Nix-based Haskell projects, you have to use Stack for managing your projects. This small package can be used in place of Stack, making Intero work with pure Haskell/Nix projects.

###### Things done

- [x] Tested using sandboxing
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [x] Tested compilation of all pkgs that depend on this change
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

/cc @shlevy =)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/24853
base-commit: f556d94527a4246c044586fa47904643b8c4a89d
