From: "dyrnade" <dyrnade@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] native host connector for gnome extensions: init at 7d99523e90805cb65027cc2f5f1191a957dcf276
Date: Fri, 24 Mar 2017 11:27:09 +0000
Message-ID: <24283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24283
X-GitHub-Login: dyrnade
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
In order to install gnome extensions, native host connector is needed.
This pkg works for Firefox without gnome-extension addon of Firefox.
https://wiki.gnome.org/Projects/GnomeShellIntegrationForChrome/Installation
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
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/24283
base-commit: 8f609149d12e6e4c0d4f01b59216ba52c81cb4e5
