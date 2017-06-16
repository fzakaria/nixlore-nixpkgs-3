From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tint2: 0.14.5 -> 0.14.6
Date: Fri, 16 Jun 2017 12:17:41 +0000
Message-ID: <26642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26642
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Update to new version.

**[ChangeLog](https://gitlab.com/o9000/tint2/blob/0.14.6/ChangeLog):**

2017-06-11 0.14.6
- Fixes:
  - Take into account border width when computing text height
  - Taskbar: Fix task icon size limits
  - Executor: Do not output last line if it is not terminated by newline
- Enhancements:
  - Re-execute tint2 on SIGUSR2.
    This is useful for preserving config options and environment when updating tint2.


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
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/26642
base-commit: 9f399c40e92c452d6133c04c46c0a41196db1f4a
