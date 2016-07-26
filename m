From: "joehenry087" <joehenry087@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Included darwin in supported platforms for lessc compiler.
Date: Tue, 26 Jul 2016 01:47:34 +0000
Message-ID: <17266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17266
X-GitHub-Login: joehenry087
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Needed to use lessc in a project and saw that the original expression only suppored linux. The expression works just fine for darwin as well though.
###### Things done
- [ ] Tested using sandboxing
  ([nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS,
    or option `build-use-chroot` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [ ] NixOS
  - [x] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/17266
base-commit: 4aadb9beb345898c7f7b06090b163e7f3debea5a
