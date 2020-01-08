From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] rxvt-unicode: rewrite plugin system
Date: Wed, 08 Jan 2020 22:49:19 +0000
Message-ID: <77347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77347
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
The current way to add plugins to urxvt is not extensible and very much not user friendly: let's change that!

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Added documentation
- [x] Tested terminfo
- [x] Tested perl packages
- [x] Tested bidi
- [x] Determined the impact on package closure size (negligible)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @doronbehar

---
GitHub: https://github.com/NixOS/nixpkgs/pull/77347
base-commit: 0ec03e182c3a3385f7da66b279a5d6b47adac869
