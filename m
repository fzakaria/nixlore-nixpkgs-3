From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update minio client and server
Date: Tue, 13 Feb 2018 22:49:22 +0000
Message-ID: <34942.c365432167@nixpkgs.nixlore.dev>
In-Reply-To: <34942@nixpkgs.nixlore.dev>
References: <34942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34942#issuecomment-365432167
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34942&attempt_id=f2f0fa93-b79b-4b1b-ac6c-46f2abbd9f27)

Partial log (click to expand)
```
/nix/store/cb9rs9pwdry4wd5gzrbz0wpf76pr6ywc-minio-2018-02-09T22-40-05Z/share/go/src/github.com/minio/minio/vendor/google.golang.org/grpc/coverage.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/7fxbh1yhagvwbdrmdyyy5ghcjhwjndhs-bash-4.4-p12/bin/bash"
/nix/store/cb9rs9pwdry4wd5gzrbz0wpf76pr6ywc-minio-2018-02-09T22-40-05Z/share/go/src/github.com/minio/minio/buildscripts/benchcmp.sh: interpreter directive changed from "/bin/bash          " to "/nix/store/7fxbh1yhagvwbdrmdyyy5ghcjhwjndhs-bash-4.4-p12/bin/bash"
/nix/store/cb9rs9pwdry4wd5gzrbz0wpf76pr6ywc-minio-2018-02-09T22-40-05Z/share/go/src/github.com/minio/minio/buildscripts/go-coverage.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/7fxbh1yhagvwbdrmdyyy5ghcjhwjndhs-bash-4.4-p12/bin/bash"
/nix/store/cb9rs9pwdry4wd5gzrbz0wpf76pr6ywc-minio-2018-02-09T22-40-05Z/share/go/src/github.com/minio/minio/buildscripts/verify-build.sh: interpreter directive changed from "/bin/bash" to "/nix/store/7fxbh1yhagvwbdrmdyyy5ghcjhwjndhs-bash-4.4-p12/bin/bash"
/nix/store/cb9rs9pwdry4wd5gzrbz0wpf76pr6ywc-minio-2018-02-09T22-40-05Z/share/go/src/github.com/minio/minio/dockerscripts/docker-entrypoint.sh: interpreter directive changed from "/bin/sh" to "/nix/store/7fxbh1yhagvwbdrmdyyy5ghcjhwjndhs-bash-4.4-p12/bin/sh"
/nix/store/cb9rs9pwdry4wd5gzrbz0wpf76pr6ywc-minio-2018-02-09T22-40-05Z/share/go/src/github.com/minio/minio/dockerscripts/healthcheck.sh: interpreter directive changed from "/bin/sh" to "/nix/store/7fxbh1yhagvwbdrmdyyy5ghcjhwjndhs-bash-4.4-p12/bin/sh"
/nix/store/cb9rs9pwdry4wd5gzrbz0wpf76pr6ywc-minio-2018-02-09T22-40-05Z/share/go/src/github.com/minio/minio/docs/orchestration/minikube/minio_distributed.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/7fxbh1yhagvwbdrmdyyy5ghcjhwjndhs-bash-4.4-p12/bin/bash"
checking for references to /build in /nix/store/cb9rs9pwdry4wd5gzrbz0wpf76pr6ywc-minio-2018-02-09T22-40-05Z...
/nix/store/yqhd8dlrlnxkil32wwl1ls4h8rn36267-minio-2018-02-09T22-40-05Z-bin
/nix/store/q7c26l9b6wppgxdawklfn0v3jgz1zpk3-minio-client-2018-02-09T23-07-36Z-bin
```
