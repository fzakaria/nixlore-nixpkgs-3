From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] arx-libertatis: 2019-02-16 -> 2019-07-22
Date: Sat, 31 Aug 2019 01:27:22 +0000
Message-ID: <67806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67806
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The crash reporter needs wrapping (#65399). The package also needs its usual update before the 19.09 release.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested execution of the game
- [x] Tested the crash reporter is wrapped and works (by killing -11 the game)
- [x] Tested execution of all binary files
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Btw, here's proof the crash reported is working:
![crash](https://user-images.githubusercontent.com/2817565/64132620-5b971e00-cdd1-11e9-900c-df3b8b1f2397.png)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/67806
base-commit: af5ddcdd6ff47fd9a550b107645e40cce73f7aa0
