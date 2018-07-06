From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gauge: 0.9.7 -> 1.0.0
Date: Fri, 06 Jul 2018 10:19:19 +0000
Message-ID: <43107.c402993394@nixpkgs.nixlore.dev>
In-Reply-To: <43107@nixpkgs.nixlore.dev>
References: <43107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43107#issuecomment-402993394
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43107&attempt_id=717e4929-121a-4d4b-8800-1ca8113893a7)

Attempted: gauge

Partial log (click to expand)
```
/nix/store/xzklmhlsfarswspgnq6b1kwp03w0h6f0-gauge-1.0.0/share/go/src/github.com/getgauge/gauge/build/mkdeb.sh: interpreter directive changed from "/bin/bash" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/bash"
/nix/store/xzklmhlsfarswspgnq6b1kwp03w0h6f0-gauge-1.0.0/share/go/src/github.com/getgauge/gauge/build/mkrpm.sh: interpreter directive changed from "/bin/bash" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/bash"
/nix/store/xzklmhlsfarswspgnq6b1kwp03w0h6f0-gauge-1.0.0/share/go/src/github.com/getgauge/gauge/build/package.sh: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
/nix/store/xzklmhlsfarswspgnq6b1kwp03w0h6f0-gauge-1.0.0/share/go/src/github.com/getgauge/gauge/build/publish_nightly_to_bintray.sh: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
/nix/store/xzklmhlsfarswspgnq6b1kwp03w0h6f0-gauge-1.0.0/share/go/src/github.com/getgauge/gauge/vendor/google.golang.org/grpc/codegen.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/bash"
/nix/store/xzklmhlsfarswspgnq6b1kwp03w0h6f0-gauge-1.0.0/share/go/src/github.com/getgauge/gauge/vendor/google.golang.org/grpc/coverage.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/bash"
/nix/store/xzklmhlsfarswspgnq6b1kwp03w0h6f0-gauge-1.0.0/share/go/src/github.com/getgauge/gauge/vendor/golang.org/x/sys/unix/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/bash"
/nix/store/xzklmhlsfarswspgnq6b1kwp03w0h6f0-gauge-1.0.0/share/go/src/github.com/getgauge/gauge/vendor/golang.org/x/sys/unix/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/xzklmhlsfarswspgnq6b1kwp03w0h6f0-gauge-1.0.0...
/nix/store/prhlvy5yd62dygfkm9l5i9kxmn6llskc-gauge-1.0.0-bin
```
