From: "RubenAstudillo" <RubenAstudillo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] hakuneko: init at 1.3.12
Date: Thu, 19 May 2016 06:41:07 +0000
Message-ID: <15551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15551
X-GitHub-Login: RubenAstudillo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done

Added hakuneko to nixpkgs
- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [X] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

hakuneko is a simple manga downloader from a numerous online viewing
sites

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15551
base-commit: f6f5c185ca533e52b6f0e4042971e039775dd970
