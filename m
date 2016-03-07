From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] jwm: 2.2.2 -> 1406
Date: Mon, 07 Mar 2016 14:31:25 +0000
Message-ID: <13739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13739
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done:
- [ ] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- [ ] Built on platform(s): Linux
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
###### More
- [ ] Tested the binary `jwm` using `Xephyr`.
- [ ] Integrated with `services.xserver.windowManager` based on nix expressions for other window managers.
- [ ] Did not test the integration with `services.xserver.windowManager` because I do not know how to test it.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13739
base-commit: 0ee75214f336474e127c2e3546c0406a0c4d5fa7
