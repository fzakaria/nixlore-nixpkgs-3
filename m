From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] drone: 0.5 -> 0.8.5
Date: Tue, 29 May 2018 13:29:37 +0000
Message-ID: <41200.c392776921@nixpkgs.nixlore.dev>
In-Reply-To: <41200@nixpkgs.nixlore.dev>
References: <41200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41200#issuecomment-392776921
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41200&attempt_id=12a1295c-5ea9-4b19-9a22-4907e0ec41ef)

Attempted: drone

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/6hcgkq73006mqddzqkl17cqj1m6ax18x-drone.io-0.8.5-20180329-81103a9-bin
strip is /nix/store/r5mcn9vqq80v5pfqp45d7290cis7dwp4-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/h03aqxm1caa7v4r23hy9p0ij00arvb40-drone.io-0.8.5-20180329-81103a9
/nix/store/h03aqxm1caa7v4r23hy9p0ij00arvb40-drone.io-0.8.5-20180329-81103a9/share/go/src/github.com/drone/drone/.drone.sh: interpreter directive changed from "/bin/sh" to "/nix/store/i9g6883w05pyj9aa4sl8hn945qyy6j53-bash-4.4-p19/bin/sh"
/nix/store/h03aqxm1caa7v4r23hy9p0ij00arvb40-drone.io-0.8.5-20180329-81103a9/share/go/src/github.com/drone/drone/vendor/github.com/mrjones/oauth/pre-commit.sh: interpreter directive changed from "/bin/bash" to "/nix/store/i9g6883w05pyj9aa4sl8hn945qyy6j53-bash-4.4-p19/bin/bash"
/nix/store/h03aqxm1caa7v4r23hy9p0ij00arvb40-drone.io-0.8.5-20180329-81103a9/share/go/src/github.com/drone/drone/vendor/golang.org/x/sys/unix/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/i9g6883w05pyj9aa4sl8hn945qyy6j53-bash-4.4-p19/bin/bash"
/nix/store/h03aqxm1caa7v4r23hy9p0ij00arvb40-drone.io-0.8.5-20180329-81103a9/share/go/src/github.com/drone/drone/vendor/golang.org/x/sys/unix/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/i9g6883w05pyj9aa4sl8hn945qyy6j53-bash-4.4-p19/bin/bash"
/nix/store/h03aqxm1caa7v4r23hy9p0ij00arvb40-drone.io-0.8.5-20180329-81103a9/share/go/src/github.com/drone/drone/vendor/google.golang.org/grpc/codegen.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/i9g6883w05pyj9aa4sl8hn945qyy6j53-bash-4.4-p19/bin/bash"
/nix/store/h03aqxm1caa7v4r23hy9p0ij00arvb40-drone.io-0.8.5-20180329-81103a9/share/go/src/github.com/drone/drone/vendor/google.golang.org/grpc/coverage.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/i9g6883w05pyj9aa4sl8hn945qyy6j53-bash-4.4-p19/bin/bash"
/nix/store/6hcgkq73006mqddzqkl17cqj1m6ax18x-drone.io-0.8.5-20180329-81103a9-bin
```
