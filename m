From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] multimc: fix building under chroot
Date: Wed, 02 Mar 2016 17:17:26 +0000
Message-ID: <13618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13618
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done:
- [x] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- [x] Built on platform(s): NixOS / Linux
- [x] Tested execution of all binary files (usually in `./result/bin/`)
###### More

Fixes issue #13559

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13618
base-commit: 31b5d5712300705e4ef6fd9e7a362b0dee203c91
