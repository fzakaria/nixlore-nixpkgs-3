From: "atrzaska" <atrzaska@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gem: 2.6.8 -> 2.6.10
Date: Tue, 14 Mar 2017 21:38:25 +0000
Message-ID: <23902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23902
X-GitHub-Login: atrzaska
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Gem 2.6.8 has few bugs which don't let certain gems to be built.

![screenshot from 2017-03-14 22-08-48](https://cloud.githubusercontent.com/assets/2529820/23923402/d49ea378-0906-11e7-8c8c-920322c3c2a7.png)

Reference:
[Gem 2.6.9 Release Notes](http://blog.rubygems.org/2017/01/20/2.6.9-released.html)
[Gem 2.6.10 Release Notes](http://blog.rubygems.org/2017/01/23/2.6.10-released.html)
[Github issue about the bug from screenshot](https://github.com/bundler/bundler/issues/5357)

###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/23902
base-commit: cbf87bc2b25fb7c118348a65e72a5580972d1262
