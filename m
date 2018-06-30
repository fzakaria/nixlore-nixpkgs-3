From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kbfs: 1.0.44 -> 2.1.1
Date: Sat, 30 Jun 2018 19:01:17 +0000
Message-ID: <42732.c401559950@nixpkgs.nixlore.dev>
In-Reply-To: <42732@nixpkgs.nixlore.dev>
References: <42732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42732#issuecomment-401559950
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42732&attempt_id=62f5c694-a8fd-4abb-a160-572ee533ad66)

Attempted: kbfs

Partial log (click to expand)
```
/nix/store/b9fpzaaswlifdw4qd3389rmciyxw3gi5-kbfs-2.1.1/share/go/src/github.com/keybase/kbfs/vendor/golang.org/x/sys/unix/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
/nix/store/b9fpzaaswlifdw4qd3389rmciyxw3gi5-kbfs-2.1.1/share/go/src/github.com/keybase/kbfs/vendor/go.uber.org/zap/check_license.sh: interpreter directive changed from "/bin/bash -e" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash -e"
/nix/store/b9fpzaaswlifdw4qd3389rmciyxw3gi5-kbfs-2.1.1/share/go/src/github.com/keybase/kbfs/vendor/github.com/rcrowley/go-metrics/validate.sh: interpreter directive changed from "/bin/bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
/nix/store/b9fpzaaswlifdw4qd3389rmciyxw3gi5-kbfs-2.1.1/share/go/src/github.com/keybase/kbfs/vendor/github.com/keybase/go-codec/codec/tests.sh: interpreter directive changed from "/bin/bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
/nix/store/b9fpzaaswlifdw4qd3389rmciyxw3gi5-kbfs-2.1.1/share/go/src/github.com/keybase/kbfs/vendor/github.com/keybase/go-codec/codec/prebuild.sh: interpreter directive changed from "/bin/bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
/nix/store/b9fpzaaswlifdw4qd3389rmciyxw3gi5-kbfs-2.1.1/share/go/src/github.com/keybase/kbfs/genprotocol/fmt.sh: interpreter directive changed from "/bin/bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
/nix/store/b9fpzaaswlifdw4qd3389rmciyxw3gi5-kbfs-2.1.1/share/go/src/github.com/keybase/kbfs/libkbfs/gen_mocks.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
/nix/store/b9fpzaaswlifdw4qd3389rmciyxw3gi5-kbfs-2.1.1/share/go/src/github.com/keybase/kbfs/kbfscodec/gen_mocks.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/b9fpzaaswlifdw4qd3389rmciyxw3gi5-kbfs-2.1.1...
/nix/store/n1369v8np6p8s8s2xyd1wmsrspnrircm-kbfs-2.1.1-bin
```
