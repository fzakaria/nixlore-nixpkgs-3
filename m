From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gildas: 20180601_a -> 20180701_a
Date: Sat, 07 Jul 2018 13:02:54 +0000
Message-ID: <42885.c403214306@nixpkgs.nixlore.dev>
In-Reply-To: <42885@nixpkgs.nixlore.dev>
References: <42885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42885#issuecomment-403214306
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42885&attempt_id=279a9e30-c421-41ac-8c2e-4760a9374e48)

Attempted: gildas

Partial log (click to expand)
```
compilation terminated.
make[3]: *** [/build/gildas-src-jul18a/admin/Makefile.build:257: built/x86_64-linux-gfortran-openmp/ambigs.o] Error 1
make[3]: Leaving directory '/build/gildas-src-jul18a/kernel/lib/gsys'
make[2]: *** [/build/gildas-src-jul18a/admin/Makefile.struct:19: default] Error 1
make[2]: Leaving directory '/build/gildas-src-jul18a/kernel/lib'
make[1]: *** [/build/gildas-src-jul18a/admin/Makefile.struct:19: default] Error 1
make[1]: Leaving directory '/build/gildas-src-jul18a/kernel'
make: *** [/build/gildas-src-jul18a/admin/Makefile.struct:19: default] Error 1
builder for '/nix/store/hz4fp1nppv7dcqz0mbjxdls5j1jawihf-gildas-20180701_a.drv' failed with exit code 2
error: build of '/nix/store/hz4fp1nppv7dcqz0mbjxdls5j1jawihf-gildas-20180701_a.drv' failed
```
