From: "lufia" <lufia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] google-app-engine-go-sdk: init at 1.9.53
Date: Wed, 17 May 2017 12:12:16 +0000
Message-ID: <25856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25856
X-GitHub-Login: lufia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

AppEngine SDK for Go is tools for developing, deploying, and managing apps in Google App Engine.

###### Things done

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS
- Built on platform(s)
   - [x] NixOS
   - [x] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/25856
base-commit: c2dce6a7459f87e499e976dad2c741437cad8fd5
