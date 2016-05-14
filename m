From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] xfce4-screenshooter: 1.8.1 -> 1.8.2
Date: Sat, 14 May 2016 12:53:15 +0000
Message-ID: <15454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15454
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
###### Comments
- Update to version 1.8.2.
- Use `nativeBuildInputs` for build time dependencies.
- Use the `hicolor_icon_theme` hook to perform automated cleanup of `share/icons/hicolor/index.cache`.
- Rename the package from `xfce4screenshooter` to `xfce4-screenshooter` for more consistency with other xfce4 package naming.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15454
base-commit: bfe8d8ac84f4a562a10aa961b3a3c59327384c13
