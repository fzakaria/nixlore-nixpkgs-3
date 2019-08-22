From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] nixos/pdns-recursor: implement a `settings` option
Date: Thu, 22 Aug 2019 13:13:52 +0000
Message-ID: <67251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67251
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
What @Infinisil suggested in PR #58204

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS)
- Built on platform
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS [test](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/pdns-recursor.nix)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

@Infinisil what do you suggest for safely deprecating extraConfig?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/67251
base-commit: e4506992255676b4911570f473f432cc79742515
