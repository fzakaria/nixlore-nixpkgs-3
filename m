From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [backport 18.03] gocryptfs: 1.1.1 -> 1.5
Date: Fri, 06 Jul 2018 17:00:13 +0000
Message-ID: <43124.c403091307@nixpkgs.nixlore.dev>
In-Reply-To: <43124@nixpkgs.nixlore.dev>
References: <43124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43124#issuecomment-403091307
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43124&attempt_id=d28da9a2-b05b-47e5-8f86-57fbb93268c0)

Attempted: gocryptfs

Partial log (click to expand)
```
/nix/store/ad9c1d3p2cz2ysvh8dh0j2d620rbm64k-gocryptfs-v1.5/share/go/src/github.com/rfjakob/gocryptfs/internal/stupidgcm/benchmark.bash: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/ad9c1d3p2cz2ysvh8dh0j2d620rbm64k-gocryptfs-v1.5/share/go/src/github.com/rfjakob/gocryptfs/crossbuild.bash: interpreter directive changed from "/bin/bash -eu" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash -eu"
/nix/store/ad9c1d3p2cz2ysvh8dh0j2d620rbm64k-gocryptfs-v1.5/share/go/src/github.com/rfjakob/gocryptfs/test.bash: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/ad9c1d3p2cz2ysvh8dh0j2d620rbm64k-gocryptfs-v1.5/share/go/src/github.com/rfjakob/gocryptfs/profiling/tar-extract.bash: interpreter directive changed from "/bin/bash -eu" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash -eu"
/nix/store/ad9c1d3p2cz2ysvh8dh0j2d620rbm64k-gocryptfs-v1.5/share/go/src/github.com/rfjakob/gocryptfs/profiling/write-trace.bash: interpreter directive changed from "/bin/bash -eu" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash -eu"
/nix/store/ad9c1d3p2cz2ysvh8dh0j2d620rbm64k-gocryptfs-v1.5/share/go/src/github.com/rfjakob/gocryptfs/profiling/streaming-write.bash: interpreter directive changed from "/bin/bash -eu" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash -eu"
/nix/store/ad9c1d3p2cz2ysvh8dh0j2d620rbm64k-gocryptfs-v1.5/share/go/src/github.com/rfjakob/gocryptfs/profiling/streaming-read.bash: interpreter directive changed from "/bin/bash -eu" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash -eu"
/nix/store/ad9c1d3p2cz2ysvh8dh0j2d620rbm64k-gocryptfs-v1.5/share/go/src/github.com/rfjakob/gocryptfs/build.bash: interpreter directive changed from "/bin/bash -eu" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash -eu"
checking for references to /build in /nix/store/ad9c1d3p2cz2ysvh8dh0j2d620rbm64k-gocryptfs-v1.5...
/nix/store/2nz10bk0pf1w6a684l3j4nsxw4iz1n80-gocryptfs-v1.5-bin
```
