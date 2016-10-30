From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] faust 1 and 2 update, plus adapt affected pkgs
Date: Sun, 30 Oct 2016 12:15:04 +0000
Message-ID: <19992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19992
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Sorry for the many changes, but they are all kind of inter-related: faust got a new library organization, so all faust code needs to be updated.

I figured it made sense to also put my faust DSP in it's own sub-category, as requested  [here](https://github.com/NixOS/nixpkgs/pull/17215#issuecomment-235058927).

I also added the 2 new DSP's that originated that request in https://github.com/NixOS/nixpkgs/pull/17215.
###### Things done
- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/19992
base-commit: c30ff9effc1199e736a52f1b5175166530915211
