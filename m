From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] sc-controller: 0.4.3 -> 0.4.4
Date: Sun, 02 Sep 2018 09:21:19 +0000
Message-ID: <45939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45939
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Fix #45144 

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s)
- [ ] Tested compilation of all pkgs that depend on this change
- [x] Tested execution of all binary files
- [x] Determined the impact on package closure size (x1.9 increase)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

I submitted to upstream this patch and it was confirmed to work on other systems as well as NixOS, it should be removed in the next release.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/45939
base-commit: e2a731fc5cc18a37434cf209bbcb785d0769b06f
