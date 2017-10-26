From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] xorg.bitmap: init at 1.0.8
Date: Thu, 26 Oct 2017 20:08:53 +0000
Message-ID: <30837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30837
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
I wanted to make old-school desktop backgrounds

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s)
- [x] Tested compilation of all pkgs that depend on this change (none)
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Issues

The application is working but the layout seems broken. I'm not sure how it's supposed to look but the buttons are missing labels/icons and clicking on the save buttons yields 

    Warning: MenuButton:  Could not find menu widget named menu.

Is it missing some dependency?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/30837
base-commit: 700fc57f347bb859daaf98ab5e6cffe31b32e3b4
