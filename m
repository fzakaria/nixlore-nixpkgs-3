From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] kbd: 2.0.3 -> 2.0.4
Date: Tue, 11 Jul 2017 15:00:13 +0000
Message-ID: <27304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27304
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Resuming PR #22793:
The unicode_{start,stop} scripts fail due to a hardcoded path.
I patched that and also updated the package.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using (nope, it's a mass rebuild)
- [x] Tested execution of all binary files
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

cc @grahamc @therealpxc @matthiasbeyer @pSub

---
GitHub: https://github.com/NixOS/nixpkgs/pull/27304
base-commit: 61764cbba4619307d0abf987bc67369112dfb7c1
