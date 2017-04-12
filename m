From: "dasuxullebt" <dasuxullebt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] teamviewer: keep RTlib directory
Date: Wed, 12 Apr 2017 23:23:37 +0000
Message-ID: <24862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24862
X-GitHub-Login: dasuxullebt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

…mands, etc. -- beforehand, the client failed, because TVGuiDelegate did not find all symbols.

###### Motivation for this change
The client did not work. see [my post on the mailing list](https://mailman.science.uu.nl/pipermail/nix-dev/2017-April/023392.html)

###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/24862
base-commit: 75f1a55fbe8a98b497828fd77f6c117d587a62da
