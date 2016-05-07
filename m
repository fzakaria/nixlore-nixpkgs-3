From: "jml" <jml@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] oauth2_proxy: create new module for service
Date: Sat, 07 May 2016 08:02:33 +0000
Message-ID: <15283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15283
X-GitHub-Login: jml
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch adds a module for oauth2_proxy, exposing all of the options for the binary in what I hope is a sensible manner.

I've tested the module on my own (alas, private) NixOS deployment. I looked through the todo list below and they all seem like options relevant to packages rather than modules.

This is my first substantive patch to NixOS, so please let me know if I'm missing any conventions.

Thanks,
jml
###### Things done
- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [ ] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---

This change is [https://reviewable.io/review_button.svg](https://reviewable.io/reviews/nixos/nixpkgs/15283)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15283
base-commit: edc36a0091c61cc60d3607d5e73ad22e078f8307
