From: "stesie" <stesie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/12] Idea updates
Date: Sun, 04 Sep 2016 11:52:09 +0000
Message-ID: <18287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18287
X-GitHub-Login: stesie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Update the whole IntelliJ Toolbox to most recent versions (mostly 2016.2.x)

For CLion, RubyMine and Webstorm this pull request changes versions from their old per-version licensing model to the new subscription model. Therefore I've also added packages for older versions where suitable.
###### Things done
- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/18287
base-commit: dd3b6ef357b18a5fd1793c803f4d54ec080f70a0
