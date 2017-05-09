From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] phwmon: 2016-03-13 -> 2017-04-10
Date: Tue, 09 May 2017 18:52:25 +0000
Message-ID: <25652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25652
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Update to current snapshot.

[Commit history:](https://gitlab.com/o9000/phwmon/commits/master)

- 10 Apr, 2017 3 commits

    Hide swap icon when there is no swap available
    Consistent indentation
    Merge branch 'master' into 'master'

- 09 Apr, 2017 7 commits

    Change default swap fg color 
    Fix fg colors usage info
    Add option to (try and) invert icon ordering
    [tooltip] Add option to display RAM/Swap usage in percents
    Allow specifying refresh interval
    Add ability to launch system monitor on left click
    Add swap usage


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
GitHub: https://github.com/NixOS/nixpkgs/pull/25652
base-commit: 779ae064674aa9645bcefaacbc83f942e2ef759f
