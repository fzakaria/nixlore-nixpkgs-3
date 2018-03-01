From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgmanage: fix build
Date: Thu, 01 Mar 2018 17:41:29 +0000
Message-ID: <36164.c369670830@nixpkgs.nixlore.dev>
In-Reply-To: <36164@nixpkgs.nixlore.dev>
References: <36164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36164#issuecomment-369670830
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36164&attempt_id=41d6cda1-4009-454d-8fce-8a533130f418)

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/qi7xks1hdbik3kjl44cdcsw54p1bpyy3-nixos-test-driver
stripping (with flags -S) in /nix/store/qi7xks1hdbik3kjl44cdcsw54p1bpyy3-nixos-test-driver/lib  /nix/store/qi7xks1hdbik3kjl44cdcsw54p1bpyy3-nixos-test-driver/bin
patching script interpreter paths in /nix/store/qi7xks1hdbik3kjl44cdcsw54p1bpyy3-nixos-test-driver
/nix/store/qi7xks1hdbik3kjl44cdcsw54p1bpyy3-nixos-test-driver/bin/.nixos-test-driver-wrapped: interpreter directive changed from " /somewhere/perl -w" to "/nix/store/b5a764yzqpgx03xyhd4kayipzpy84a6m-perl-5.24.3/bin/perl -w"
checking for references to /build in /nix/store/qi7xks1hdbik3kjl44cdcsw54p1bpyy3-nixos-test-driver...
cannot build derivation '/nix/store/mjmh60i2xnr4fv92x6q48rrvy1c60n3i-nixos-test-driver-pgmanage.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/d4h9vhn5rgs835v0rddkga3gh07z4qfr-vm-test-run-pgmanage.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/d4h9vhn5rgs835v0rddkga3gh07z4qfr-vm-test-run-pgmanage.drv' failed
```
