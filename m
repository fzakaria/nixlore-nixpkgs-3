From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Minio server and client update
Date: Wed, 16 May 2018 22:04:43 +0000
Message-ID: <40616.c389680624@nixpkgs.nixlore.dev>
In-Reply-To: <40616@nixpkgs.nixlore.dev>
References: <40616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40616#issuecomment-389680624
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40616&attempt_id=690d84c6-cd92-4d44-a1cc-c16693715177)

Attempted: minio, minio-client

Partial log (click to expand)
```
/nix/store/yz23jmm36242v60y5r0mw52wq7qimdam-minio-client-2018-04-28T00-08-20Z/share/go/src/github.com/minio/mc/contributors.sh: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/yz23jmm36242v60y5r0mw52wq7qimdam-minio-client-2018-04-28T00-08-20Z/share/go/src/github.com/minio/mc/functional-tests.sh: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/yz23jmm36242v60y5r0mw52wq7qimdam-minio-client-2018-04-28T00-08-20Z/share/go/src/github.com/minio/mc/buildscripts/checkdeps.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/yz23jmm36242v60y5r0mw52wq7qimdam-minio-client-2018-04-28T00-08-20Z/share/go/src/github.com/minio/mc/buildscripts/build.sh: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/yz23jmm36242v60y5r0mw52wq7qimdam-minio-client-2018-04-28T00-08-20Z/share/go/src/github.com/minio/mc/buildscripts/go-coverage.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/yz23jmm36242v60y5r0mw52wq7qimdam-minio-client-2018-04-28T00-08-20Z/share/go/src/github.com/minio/mc/vendor/golang.org/x/sys/unix/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/yz23jmm36242v60y5r0mw52wq7qimdam-minio-client-2018-04-28T00-08-20Z/share/go/src/github.com/minio/mc/vendor/golang.org/x/sys/unix/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/yz23jmm36242v60y5r0mw52wq7qimdam-minio-client-2018-04-28T00-08-20Z...
/nix/store/w44xnfj0njj0krwcz1xlw0ykxh7nz4xx-minio-2018-05-11T00-29-24Z-bin
/nix/store/wzgap9hvhx4qdh0r5x5xgh98ydd3ilv0-minio-client-2018-04-28T00-08-20Z-bin
```
