From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus: correctly set version information
Date: Wed, 16 May 2018 22:04:41 +0000
Message-ID: <40617.c389680617@nixpkgs.nixlore.dev>
In-Reply-To: <40617@nixpkgs.nixlore.dev>
References: <40617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40617#issuecomment-389680617
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40617&attempt_id=363eb6fb-3916-4263-babe-9d67cd55d81c)

Attempted: prometheus_2

Partial log (click to expand)
```
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/0ikap5sgkf5wj4s09yhqdbsiigw3i78w-prometheus-2.2.1
/nix/store/0ikap5sgkf5wj4s09yhqdbsiigw3i78w-prometheus-2.2.1/share/go/src/github.com/prometheus/prometheus/scripts/check_license.sh: interpreter directive changed from "/bin/sh" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/sh"
/nix/store/0ikap5sgkf5wj4s09yhqdbsiigw3i78w-prometheus-2.2.1/share/go/src/github.com/prometheus/prometheus/scripts/genproto.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/0ikap5sgkf5wj4s09yhqdbsiigw3i78w-prometheus-2.2.1/share/go/src/github.com/prometheus/prometheus/vendor/golang.org/x/sys/unix/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/0ikap5sgkf5wj4s09yhqdbsiigw3i78w-prometheus-2.2.1/share/go/src/github.com/prometheus/prometheus/vendor/golang.org/x/sys/unix/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/0ikap5sgkf5wj4s09yhqdbsiigw3i78w-prometheus-2.2.1/share/go/src/github.com/prometheus/prometheus/vendor/google.golang.org/appengine/internal/regen.sh: interpreter directive changed from "/bin/bash -e" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash -e"
/nix/store/0ikap5sgkf5wj4s09yhqdbsiigw3i78w-prometheus-2.2.1/share/go/src/github.com/prometheus/prometheus/vendor/google.golang.org/grpc/codegen.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/0ikap5sgkf5wj4s09yhqdbsiigw3i78w-prometheus-2.2.1/share/go/src/github.com/prometheus/prometheus/vendor/google.golang.org/grpc/coverage.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/sfav8xc7d6gqgmqlgm36w4xi42j43zf0-prometheus-2.2.1-bin
```
