From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cloud9: init at 1.0.0-alpha
Date: Mon, 04 Apr 2016 07:21:23 +0000
Message-ID: <14437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14437
X-GitHub-Login: tomberek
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
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
###### More

I am not very familiar with NPM packaging and this also seems to be a non-standard packaging setup. I would welcome any help to figure out a way to use the proper build tools. I did test this and it works as a service on NixOS.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14437
base-commit: bcc8e0ca1e48747cc54cc7c50fbd50bb341d2f89
