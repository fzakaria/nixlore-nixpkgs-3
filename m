From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hisat2: init 2.1.0
Date: Thu, 16 Aug 2018 08:39:47 +0000
Message-ID: <45102.c413470219@nixpkgs.nixlore.dev>
In-Reply-To: <45102@nixpkgs.nixlore.dev>
References: <45102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45102#issuecomment-413470219
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45102&attempt_id=7619dbcd-ef1c-4bea-b548-b1fce5b54f1a)

Attempted: hisat2

Partial log (click to expand)
```
 -I third_party \
-o hisat2-build-s hisat2_build.cpp \
ccnt_lut.cpp ref_read.cpp alphabet.cpp shmem.cpp edit.cpp gfm.cpp reference.cpp ds.cpp multikey_qsort.cpp limit.cpp random_source.cpp tinythread.cpp diff_sample.cpp hisat2_build_main.cpp \
-lpthread
/nix/store/7q3ayirslrcva28wava6zpjcflcz1h3b-bash-4.4-p23/bin/bash: hostname: command not found
g++: error: unrecognized command line option '-m32'
g++: error: unrecognized command line option '-msse2'
make: *** [Makefile:275: hisat2-build-s] Error 1
builder for '/nix/store/5x70gn8zbfww8f1hzvjd8yawrd2z9yxa-hisat2-2.1.0.drv' failed with exit code 2
error: build of '/nix/store/5x70gn8zbfww8f1hzvjd8yawrd2z9yxa-hisat2-2.1.0.drv' failed
```
