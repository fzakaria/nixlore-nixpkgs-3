From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] flexget: 2.10.82 -> 2.12.8
Date: Sun, 25 Feb 2018 17:12:31 +0000
Message-ID: <35557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35557
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Fix #34785 

###### Things done
- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s)
- [x] Tested compilation of all pkgs that depend on this change (none)
- [x] Tested execution of all binary files
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notes
- The package distributed on PyPi doesn't seem to include the library needed to run tests; so you have to get it with FetchFromGitHub if you want to try it.
- There are 409 test failures. I don't know it they are just broken or it's NixOS' fault.
- I haven't tried flexget besides running the two executables. I have never used this software: some user should maybe try this.
---

cc @domenkozar @tari

---
GitHub: https://github.com/NixOS/nixpkgs/pull/35557
base-commit: b02694dd45ffe06c8e537a773fa888125e4866a2
