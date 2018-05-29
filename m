From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] drone: 0.5 -> 0.8.5
Date: Tue, 29 May 2018 13:22:40 +0000
Message-ID: <41200.c392773917@nixpkgs.nixlore.dev>
In-Reply-To: <41200@nixpkgs.nixlore.dev>
References: <41200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41200#issuecomment-392773917
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41200&attempt_id=dedc3f95-1e47-4a65-9050-7ad437d9e986)

Attempted: drone

Partial log (click to expand)
```
strip is /nix/store/92d2ifxcni4n3zx9s8wnkcjlvnx5ajlc-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/pxp48hz04nnjbpzf96mvn6snndq6sqcr-drone.io-0.8.5-20180329-81103a9
/nix/store/pxp48hz04nnjbpzf96mvn6snndq6sqcr-drone.io-0.8.5-20180329-81103a9/share/go/src/github.com/drone/drone/vendor/golang.org/x/sys/unix/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/m47apl3hq3i52fzy2cz24378p0xn4lyx-bash-4.4-p19/bin/bash"
/nix/store/pxp48hz04nnjbpzf96mvn6snndq6sqcr-drone.io-0.8.5-20180329-81103a9/share/go/src/github.com/drone/drone/vendor/golang.org/x/sys/unix/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/m47apl3hq3i52fzy2cz24378p0xn4lyx-bash-4.4-p19/bin/bash"
/nix/store/pxp48hz04nnjbpzf96mvn6snndq6sqcr-drone.io-0.8.5-20180329-81103a9/share/go/src/github.com/drone/drone/vendor/github.com/mrjones/oauth/pre-commit.sh: interpreter directive changed from "/bin/bash" to "/nix/store/m47apl3hq3i52fzy2cz24378p0xn4lyx-bash-4.4-p19/bin/bash"
/nix/store/pxp48hz04nnjbpzf96mvn6snndq6sqcr-drone.io-0.8.5-20180329-81103a9/share/go/src/github.com/drone/drone/vendor/google.golang.org/grpc/codegen.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/m47apl3hq3i52fzy2cz24378p0xn4lyx-bash-4.4-p19/bin/bash"
/nix/store/pxp48hz04nnjbpzf96mvn6snndq6sqcr-drone.io-0.8.5-20180329-81103a9/share/go/src/github.com/drone/drone/vendor/google.golang.org/grpc/coverage.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/m47apl3hq3i52fzy2cz24378p0xn4lyx-bash-4.4-p19/bin/bash"
/nix/store/pxp48hz04nnjbpzf96mvn6snndq6sqcr-drone.io-0.8.5-20180329-81103a9/share/go/src/github.com/drone/drone/.drone.sh: interpreter directive changed from "/bin/sh" to "/nix/store/m47apl3hq3i52fzy2cz24378p0xn4lyx-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/pxp48hz04nnjbpzf96mvn6snndq6sqcr-drone.io-0.8.5-20180329-81103a9...
/nix/store/8ypd3p4c35ryj0hjv3jzawhmhpdnrhdn-drone.io-0.8.5-20180329-81103a9-bin
```
