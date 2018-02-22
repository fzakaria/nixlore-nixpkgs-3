From: "troydm" <troydm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rtl8192eu: init at 4.4.1
Date: Thu, 22 Feb 2018 19:23:55 +0000
Message-ID: <35356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35356
X-GitHub-Login: troydm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
lack of rtl8192eu package that is must have for all using that Realtek Wi-Fi chipset

###### Things done

- [ ] Tested using nix-build and insmod, works fine with D-Link DWA-131 (which uses rtl8192eu), heck it's the only stable way to use wireless network on my laptop unfortunetly
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/35356
base-commit: 8cd9194a8008fe8250afe059d57201b34e370fcd
