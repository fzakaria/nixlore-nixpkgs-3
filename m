From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] docker-compose: 1.5.2 -> 1.6.2
Date: Fri, 25 Mar 2016 09:40:09 +0000
Message-ID: <14194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14194
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done:
- [ ] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- Built on platform(s)
  - [X] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md). 

---

Also brings the following changes:
- cached-property: init at 1.3.0
- docker-py: 1.5.0 -> 1.7.2
- dockerpty: 0.3.4 -> 0.4.1

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14194
base-commit: 32b7b0009f168cb7e020d297c2f336ef352e9ec1
