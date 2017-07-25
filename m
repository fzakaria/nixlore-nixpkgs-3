From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] Envoy: init at 1.3.0
Date: Tue, 25 Jul 2017 00:09:56 +0000
Message-ID: <27629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27629
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I'm using Envoy at work.

###### Things done

- [x] Tested using sandboxing
- Built on platform(s)
   - [x] NixOS
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

I don't know if the `libevent` bump breaks anything, or possibly causes a mass rebuild.

Requisite package updates (and additions) have been split into separate commits.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/27629
base-commit: cd4d0c72a8fccd1e943b66afc40225105bf63b47
