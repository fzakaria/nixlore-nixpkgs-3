From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] protobuf3_6: init at 3.6.1
Date: Tue, 25 Sep 2018 02:19:15 +0000
Message-ID: <47307.c424185229@nixpkgs.nixlore.dev>
In-Reply-To: <47307@nixpkgs.nixlore.dev>
References: <47307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47307#issuecomment-424185229
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47307&attempt_id=c974605d-089b-4181-9273-ed7f057b7d19)

Attempted: protobuf, protobuf3_6

Partial log (click to expand)
```
 /nix/store/4x7dp4fkx81bf1iw4kphpbfpick844rs-coreutils-8.29/bin/mkdir -p '/nix/store/0a17pqjvqd4ys4rc9ifrndzqp8wnff7w-protobuf-3.6.1/include/google/protobuf/compiler/objectivec'
 /nix/store/4x7dp4fkx81bf1iw4kphpbfpick844rs-coreutils-8.29/bin/install -c -m 644  google/protobuf/compiler/objectivec/objectivec_generator.h google/protobuf/compiler/objectivec/objectivec_helpers.h '/nix/store/0a17pqjvqd4ys4rc9ifrndzqp8wnff7w-protobuf-3.6.1/include/google/protobuf/compiler/objectivec'
make[2]: Leaving directory '/private/tmp/nix-build-protobuf-3.6.1.drv-0/source/src'
make[1]: Leaving directory '/private/tmp/nix-build-protobuf-3.6.1.drv-0/source/src'
post-installation fixup
strip is /nix/store/4w56qihlrddav67p7d1vy5qkyayaqw11-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/0a17pqjvqd4ys4rc9ifrndzqp8wnff7w-protobuf-3.6.1/lib  /nix/store/0a17pqjvqd4ys4rc9ifrndzqp8wnff7w-protobuf-3.6.1/bin
patching script interpreter paths in /nix/store/0a17pqjvqd4ys4rc9ifrndzqp8wnff7w-protobuf-3.6.1
/nix/store/hjchiwhfyayq9566cpb59vcfyfvrvdr8-protobuf-3.4.1
/nix/store/0a17pqjvqd4ys4rc9ifrndzqp8wnff7w-protobuf-3.6.1
```
