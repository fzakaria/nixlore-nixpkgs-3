From: "ankhers" <ankhers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] [WIP] Fix rebar3 release
Date: Tue, 19 Mar 2019 16:22:31 +0000
Message-ID: <57909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57909
X-GitHub-Login: ankhers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not quite ready to have this merged yet. I'm just putting this up so that people are able to test my changes. I would appreciate any feedback.

###### Motivation for this change
I wrote a [rebar32nix](https://github.com/ankhers/rebar32nix) tool (Read: rebar3 to nix) in order to help with building Erlang applications. I needed to make some minor modifications to the builder in order for my tool to work.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/57909
base-commit: 0cbe2fa18cd5c3d788b7045a76984241227f20d0
