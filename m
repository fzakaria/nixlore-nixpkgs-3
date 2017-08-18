From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] mate: caja-extensions: init at 1.18.1, engrampa: init at 1.18.2
Date: Fri, 18 Aug 2017 03:27:27 +0000
Message-ID: <28362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28362
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Add [Caja Extensions](https://github.com/mate-desktop/caja-extensions), which is a set of extensions for [Caja](https://github.com/mate-desktop/caja), the [MATE](http://www.mate-desktop.org) file manager.

Add `cajWithExtensions`, a wrapper to `caja` to give access to a list of extensions.

Add [Engrampa](https://github.com/mate-desktop/engrampa), a file archiver for [MATE](http://www.mate-desktop.org).

###### Things done

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/28362
base-commit: efc95339c0604e5c562a362312c9c476411f99cb
