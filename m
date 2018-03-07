From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdb: Flexible target matching for darwin
Date: Wed, 07 Mar 2018 17:44:05 +0000
Message-ID: <36378.c371221439@nixpkgs.nixlore.dev>
In-Reply-To: <36378@nixpkgs.nixlore.dev>
References: <36378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36378#issuecomment-371221439
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36378&attempt_id=47615b07-063e-427d-82f3-189cbaa88dc5)

Partial log (click to expand)
```
make[3]: Leaving directory '/private/tmp/nix-build-gdb-8.1.drv-0/gdb-8.1/gdb'
make[2]: Leaving directory '/private/tmp/nix-build-gdb-8.1.drv-0/gdb-8.1/gdb'
make[1]: Nothing to be done for 'install-target'.
make[1]: Leaving directory '/private/tmp/nix-build-gdb-8.1.drv-0/gdb-8.1'
removed '/nix/store/zam77k38hpbpkfzlza506m9zsf9yfsr5-gdb-8.1/share/info/bfd.info'
post-installation fixup
gzipping man pages under /nix/store/zam77k38hpbpkfzlza506m9zsf9yfsr5-gdb-8.1/share/man/
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/zam77k38hpbpkfzlza506m9zsf9yfsr5-gdb-8.1/bin
patching script interpreter paths in /nix/store/zam77k38hpbpkfzlza506m9zsf9yfsr5-gdb-8.1
```
