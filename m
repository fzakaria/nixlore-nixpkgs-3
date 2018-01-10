From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] refind: 0.10.3 -> 0.11.2
Date: Wed, 10 Jan 2018 04:05:27 +0000
Message-ID: <33687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33687
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

 * Unbreak refind
 * Update refind

See #33686 for a use-case where this built refind is in use.

The patches have been removed, there are no patches on debian's build.

###### Things done

- Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - NixOS
- NOT ~~Tested execution of all binary files (usually in `./result/bin/`)~~ It is assumed they are in the state they were before.
  * I have not tested `refind-install`, it should work if it worked.
  * The `refind-mkrlconf` and `refind-mvrefind` have been executed but not tested.
  * The `refind-mkfont` program has been used up to printing usage.
- Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/33687
base-commit: 59ba2fe571d98c65373305ed42f802f87daa3e35
