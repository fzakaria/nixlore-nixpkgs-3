From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Minio server and client update
Date: Wed, 16 May 2018 21:54:08 +0000
Message-ID: <40616.c389678054@nixpkgs.nixlore.dev>
In-Reply-To: <40616@nixpkgs.nixlore.dev>
References: <40616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40616#issuecomment-389678054
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40616&attempt_id=4ef80241-47b5-4e15-9b11-87202842d153)

Attempted: minio, minio-client

Partial log (click to expand)
```
/nix/store/a8yykjd68xdjcw8c38pqkszw28kf57sc-minio-2018-05-11T00-29-24Z/share/go/src/github.com/minio/minio/vendor/github.com/streadway/amqp/certs.sh: interpreter directive changed from "/bin/sh" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/sh"
/nix/store/a8yykjd68xdjcw8c38pqkszw28kf57sc-minio-2018-05-11T00-29-24Z/share/go/src/github.com/minio/minio/vendor/google.golang.org/appengine/internal/regen.sh: interpreter directive changed from "/bin/bash -e" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/bash -e"
/nix/store/a8yykjd68xdjcw8c38pqkszw28kf57sc-minio-2018-05-11T00-29-24Z/share/go/src/github.com/minio/minio/vendor/google.golang.org/grpc/codegen.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/bash"
/nix/store/a8yykjd68xdjcw8c38pqkszw28kf57sc-minio-2018-05-11T00-29-24Z/share/go/src/github.com/minio/minio/vendor/google.golang.org/grpc/coverage.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/bash"
/nix/store/a8yykjd68xdjcw8c38pqkszw28kf57sc-minio-2018-05-11T00-29-24Z/share/go/src/github.com/minio/minio/buildscripts/benchcmp.sh: interpreter directive changed from "/bin/bash          " to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/bash"
/nix/store/a8yykjd68xdjcw8c38pqkszw28kf57sc-minio-2018-05-11T00-29-24Z/share/go/src/github.com/minio/minio/buildscripts/go-coverage.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/bash"
/nix/store/a8yykjd68xdjcw8c38pqkszw28kf57sc-minio-2018-05-11T00-29-24Z/share/go/src/github.com/minio/minio/buildscripts/verify-build.sh: interpreter directive changed from "/bin/bash" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/a8yykjd68xdjcw8c38pqkszw28kf57sc-minio-2018-05-11T00-29-24Z...
/nix/store/3gw3s43lrjvg4smk3v6wmlx8bm2d9w6w-minio-2018-05-11T00-29-24Z-bin
/nix/store/mv2p5gdm84nfpzwxb16555zc75mz48q5-minio-client-2018-04-28T00-08-20Z-bin
```
