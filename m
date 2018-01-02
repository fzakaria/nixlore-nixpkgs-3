From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] xkbmon: init at 0.1
Date: Tue, 02 Jan 2018 19:25:55 +0000
Message-ID: <33345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33345
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Add [`xkbmon`](https://github.com/xkbmon/xkbmon), a command-line keyboard layout monitor for X11.

Features:
- real-time monitoring with zero CPU usage
- output layout in lower, upper or camel case

It can easily be used as a [keyboard layout applet in the `tint2`](https://gitlab.com/o9000/tint2/wikis/ThirdPartyApplets#keyboard-layout) panel.

![tint2](https://user-images.githubusercontent.com/1217934/34496733-6f92312e-efd9-11e7-8664-0cf56946433c.png)

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/33345
base-commit: d8141bc059cb0a7aaa3329bad24c5226d46b4e71
