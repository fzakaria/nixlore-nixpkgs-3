From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] abook: fix build with gcc5
Date: Sun, 13 Mar 2016 07:03:53 +0000
Message-ID: <13875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13875
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done:
- [X] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- [X] Built on platform(s):  Linux
- [X] Tested execution of all binary files (usually in `./result/bin/`)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13875
base-commit: fbf59749d355292ddee549b367b93fdef281c139
