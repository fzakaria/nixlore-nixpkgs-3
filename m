From: "boobiesinc" <boobiesinc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libgcrypt download 404 due to changed path
Date: Tue, 17 May 2016 07:58:13 +0000
Message-ID: <15511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15511
X-GitHub-Login: boobiesinc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

closes #15510

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15511
base-commit: e429a4012e908a8a553654cc456ebf213cb962ca
