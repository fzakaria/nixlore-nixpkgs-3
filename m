From: "richardipsum" <richardipsum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] luaiconv: init at 7
Date: Sat, 30 Sep 2017 11:27:54 +0000
Message-ID: <29949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29949
X-GitHub-Login: richardipsum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Hi!

I would like to package a git network auth package known as Gitano
lua-iconv is a dependency of Gitano's

I'll be opening separate PRs for each Gitano dependency, since that should make it easier to review.

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [X] Linux
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

This package has been tested on Debian through installation and test of Gitano itself.

Thanks!
Richard

---
GitHub: https://github.com/NixOS/nixpkgs/pull/29949
base-commit: df812e348774a3d241eed4632fde80f7163c7a0e
