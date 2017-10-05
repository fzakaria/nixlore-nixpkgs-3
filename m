From: "nico202" <nico202@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ntk: 2017-04-22 -> 1.3.1000
Date: Thu, 05 Oct 2017 09:35:00 +0000
Message-ID: <30120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30120
X-GitHub-Login: nico202
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
original-male tagged yesterday it's first ntk relea use version (https://github.com/original-male/non/issues/221)

###### Things done
- changed version number to this release
- It's suggested to use fetchFromGitHub where possible instead of fetchgit
- I've added myself as a contributor to this

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- compiled the non suite over it and it works

---
GitHub: https://github.com/NixOS/nixpkgs/pull/30120
base-commit: 0eb0a404e535d8397635dbc3cf44982558a60f01
