From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pmenu: 2016-05-13 -> 2017-04-10
Date: Tue, 09 May 2017 18:39:59 +0000
Message-ID: <25651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25651
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Update to current snapshot.

[Commit history:](https://gitlab.com/o9000/pmenu/commits/master)

- 10 Apr, 2017 2 commits

    Icon theme name helper
    Use correct names for tint2 variables

- 09 Apr, 2017 1 commit

    Terminal=true support

- 08 Apr, 2017 1 commit

    Add option to turn off icons

- 05 Apr, 2017 2 commits

    Add menu item to reload settigns
    Add menu item to reload settigns

- 04 Apr, 2017 1 commit

    Support for generating the openbox static menu

- 02 Apr, 2017 7 commits

    Positioning
    Positioning
    Update readme
    Update readme
    Change --wm parameter behaviour
    Update readme
    Tidy up install script

- 01 Apr, 2017 12 commits

    Respect NoDisplay
    Escape xml properly
    Fix tooltip for builtin items
    xfce support
    Configuration option for lock/logout buttons
    Show default icon for missing icons
    Load alignment variables for menu
    Make gtk and openbox modes consistent
    Fix gtk import, add openbox settings
    Merge
    Merge branch 'master' of https://gitlab.com/o9000/pmenu
    Backport from jgmenu

- 22 Jul, 2016 2 commits

    jgmenu wrapper: cleanup
    jgmenu wrapper


###### Things done

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/25651
base-commit: 779ae064674aa9645bcefaacbc83f942e2ef759f
