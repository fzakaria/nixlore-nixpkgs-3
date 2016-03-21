From: "manveru" <manveru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] capybara-webkit: gem needs qt5Full
Date: Mon, 21 Mar 2016 09:08:02 +0000
Message-ID: <14100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14100
X-GitHub-Login: manveru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done:
- [x] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
###### More

cc @cstrahan @zimbatm

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14100
base-commit: 1d11940aac4cdb4aa9c07593b022ad22f8b97285
