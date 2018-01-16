From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] hll2390dw-cups: init at 4.0.0-1
Date: Tue, 16 Jan 2018 03:42:19 +0000
Message-ID: <33919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33919
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Adding the driver for my printer.

This driver is *unified*, it has both the lpr and cupswrapper parts in one, when compared to other older brother drivers. This is why I used the `-cups` suffix. I definitely didn't know what to use.

###### Things done

- Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - NixOS
- Tested execution of all binary files THROUGH CUPS (it prints!)
- Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/33919
base-commit: 88c16a63c6e4355f1e7f78e1727f19a1c8eabee0
