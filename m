From: "couchemar" <couchemar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] elixir: 1.2.5 -> 1.2.6
Date: Tue, 07 Jun 2016 07:59:31 +0000
Message-ID: <16037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16037
X-GitHub-Login: couchemar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Update elixir version.
###### Things done
- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [ ] NixOS
  - [ ] OS X
  - [x] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Also `ejabberd-deps` outputHash is updated.

I'm not an ejabberd user, so i interested in reasons why ejabberd with elixir is marked as broken? (cc @abbradar)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/16037
base-commit: 55cde25347eaff5943da56b16a6177866d5ffe8c
