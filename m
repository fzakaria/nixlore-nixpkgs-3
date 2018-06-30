From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kbfs: 1.0.44 -> 2.1.1
Date: Sat, 30 Jun 2018 19:02:54 +0000
Message-ID: <42732.c401560051@nixpkgs.nixlore.dev>
In-Reply-To: <42732@nixpkgs.nixlore.dev>
References: <42732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42732#issuecomment-401560051
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42732&attempt_id=ee4cc250-3137-4ae5-a435-39d14a56f18b)

Attempted: kbfs

Partial log (click to expand)
```
/nix/store/630yvlcdp9c7yg0ixgswc9974h00milj-kbfs-2.1.1/share/go/src/github.com/keybase/kbfs/kbfsfuse/kbfsfuse.sh: interpreter directive changed from "/bin/bash" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/bash"
/nix/store/630yvlcdp9c7yg0ixgswc9974h00milj-kbfs-2.1.1/share/go/src/github.com/keybase/kbfs/libkbfs/gen_mocks.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/bash"
/nix/store/630yvlcdp9c7yg0ixgswc9974h00milj-kbfs-2.1.1/share/go/src/github.com/keybase/kbfs/vendor/github.com/keybase/go-codec/codec/prebuild.sh: interpreter directive changed from "/bin/bash" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/bash"
/nix/store/630yvlcdp9c7yg0ixgswc9974h00milj-kbfs-2.1.1/share/go/src/github.com/keybase/kbfs/vendor/github.com/keybase/go-codec/codec/tests.sh: interpreter directive changed from "/bin/bash" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/bash"
/nix/store/630yvlcdp9c7yg0ixgswc9974h00milj-kbfs-2.1.1/share/go/src/github.com/keybase/kbfs/vendor/github.com/rcrowley/go-metrics/validate.sh: interpreter directive changed from "/bin/bash" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/bash"
/nix/store/630yvlcdp9c7yg0ixgswc9974h00milj-kbfs-2.1.1/share/go/src/github.com/keybase/kbfs/vendor/go.uber.org/zap/check_license.sh: interpreter directive changed from "/bin/bash -e" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/bash -e"
/nix/store/630yvlcdp9c7yg0ixgswc9974h00milj-kbfs-2.1.1/share/go/src/github.com/keybase/kbfs/vendor/golang.org/x/sys/unix/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/bash"
/nix/store/630yvlcdp9c7yg0ixgswc9974h00milj-kbfs-2.1.1/share/go/src/github.com/keybase/kbfs/vendor/golang.org/x/sys/unix/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/630yvlcdp9c7yg0ixgswc9974h00milj-kbfs-2.1.1...
/nix/store/pqzxmmm19w64b80s2j8cfzjz4gfabhnq-kbfs-2.1.1-bin
```
