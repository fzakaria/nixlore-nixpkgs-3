From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Deluge: use mkEnableOption, add test
Date: Tue, 24 Apr 2018 09:51:35 +0000
Message-ID: <33679.c383873045@nixpkgs.nixlore.dev>
In-Reply-To: <33679@nixpkgs.nixlore.dev>
References: <33679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33679#issuecomment-383873045
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.33679&attempt_id=b6061588-31bd-4afb-82d6-c83faaa9a3f7)

Attempted: tests.deluge

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/7knh82i0cc1skkr6pd3z95k5i808317j-nixos-test-driver
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7knh82i0cc1skkr6pd3z95k5i808317j-nixos-test-driver/lib  /nix/store/7knh82i0cc1skkr6pd3z95k5i808317j-nixos-test-driver/bin
patching script interpreter paths in /nix/store/7knh82i0cc1skkr6pd3z95k5i808317j-nixos-test-driver
/nix/store/7knh82i0cc1skkr6pd3z95k5i808317j-nixos-test-driver/bin/.nixos-test-driver-wrapped: interpreter directive changed from " /somewhere/perl -w" to "/nix/store/3qhzffjvl8gbiabikiqdnz4jhh9v84nz-perl-5.24.3/bin/perl -w"
checking for references to /build in /nix/store/7knh82i0cc1skkr6pd3z95k5i808317j-nixos-test-driver...
cannot build derivation '/nix/store/afyr2w9x1i7ix1dc510s9aagbjd1vncf-nixos-test-driver-deluge.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/rx65xa3fkidfb4zy6g99ac9nk8z2dj7q-vm-test-run-deluge.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/rx65xa3fkidfb4zy6g99ac9nk8z2dj7q-vm-test-run-deluge.drv' failed
```
