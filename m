From: "vidbina" <vidbina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] digitalbitbox: init at 2.2.2
Date: Fri, 12 Jan 2018 15:04:46 +0000
Message-ID: <33787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33787
X-GitHub-Login: vidbina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I just got a [digitalbitbox](https://digitalbitbox.com/) to play around with and couldn't find the apps (searched for `dbb` or `digitalbitbox`) in the nixpkgs index (or any PR or issue for that matter) so here goes...

For context's sake: Squashed it from [this branch on top of the latest master](https://github.com/vidbina/nixpkgs/tree/add/digitalbitbox-pre-rebase) which followed from [this branch based on my `nixos-version --revision`](https://github.com/vidbina/nixpkgs/tree/wip/digitalbitbox). Maybe that helps clarify some decisions made; however messy.

![2018-01-12-160210_3200x1800_scrot](https://user-images.githubusercontent.com/335406/34880853-0a5e3236-f7b2-11e7-9a35-cf85d79bdbec.png)

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/33787
base-commit: e21057ae4fd7f210047066d0474c194b072b49a0
