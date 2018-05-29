From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] drone: 0.5 -> 0.8.5
Date: Tue, 29 May 2018 13:31:02 +0000
Message-ID: <41200.c392777379@nixpkgs.nixlore.dev>
In-Reply-To: <41200@nixpkgs.nixlore.dev>
References: <41200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41200#issuecomment-392777379
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41200&attempt_id=e33d37be-5cc8-4d59-9f0d-caf8733d0bc1)

Attempted: drone

Partial log (click to expand)
```
strip is /nix/store/8yfik687kfccisxnad42j19lfb7ij9b4-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/apd3kc7326nnjikbh62y96pfiry23gj2-drone.io-0.8.5-20180329-81103a9
/nix/store/apd3kc7326nnjikbh62y96pfiry23gj2-drone.io-0.8.5-20180329-81103a9/share/go/src/github.com/drone/drone/vendor/github.com/mrjones/oauth/pre-commit.sh: interpreter directive changed from "/bin/bash" to "/nix/store/vnb8q2h7951gd551nm2vq2g6n8296g5b-bash-4.4-p19/bin/bash"
/nix/store/apd3kc7326nnjikbh62y96pfiry23gj2-drone.io-0.8.5-20180329-81103a9/share/go/src/github.com/drone/drone/vendor/google.golang.org/grpc/codegen.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/vnb8q2h7951gd551nm2vq2g6n8296g5b-bash-4.4-p19/bin/bash"
/nix/store/apd3kc7326nnjikbh62y96pfiry23gj2-drone.io-0.8.5-20180329-81103a9/share/go/src/github.com/drone/drone/vendor/google.golang.org/grpc/coverage.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/vnb8q2h7951gd551nm2vq2g6n8296g5b-bash-4.4-p19/bin/bash"
/nix/store/apd3kc7326nnjikbh62y96pfiry23gj2-drone.io-0.8.5-20180329-81103a9/share/go/src/github.com/drone/drone/vendor/golang.org/x/sys/unix/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/vnb8q2h7951gd551nm2vq2g6n8296g5b-bash-4.4-p19/bin/bash"
/nix/store/apd3kc7326nnjikbh62y96pfiry23gj2-drone.io-0.8.5-20180329-81103a9/share/go/src/github.com/drone/drone/vendor/golang.org/x/sys/unix/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/vnb8q2h7951gd551nm2vq2g6n8296g5b-bash-4.4-p19/bin/bash"
/nix/store/apd3kc7326nnjikbh62y96pfiry23gj2-drone.io-0.8.5-20180329-81103a9/share/go/src/github.com/drone/drone/.drone.sh: interpreter directive changed from "/bin/sh" to "/nix/store/vnb8q2h7951gd551nm2vq2g6n8296g5b-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/apd3kc7326nnjikbh62y96pfiry23gj2-drone.io-0.8.5-20180329-81103a9...
/nix/store/070ac7ivy480b1sivx760pq57jc0gxsk-drone.io-0.8.5-20180329-81103a9-bin
```
