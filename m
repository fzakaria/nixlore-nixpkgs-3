From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus: correctly set version information
Date: Wed, 16 May 2018 21:55:50 +0000
Message-ID: <40617.c389678486@nixpkgs.nixlore.dev>
In-Reply-To: <40617@nixpkgs.nixlore.dev>
References: <40617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40617#issuecomment-389678486
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40617&attempt_id=1b2d990e-7a1a-4252-9414-4c6ee90e505b)

Attempted: prometheus_2

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/lcjv77linw97aqz03i2d8vvbryaqsgqn-prometheus-2.2.1
/nix/store/lcjv77linw97aqz03i2d8vvbryaqsgqn-prometheus-2.2.1/share/go/src/github.com/prometheus/prometheus/scripts/check_license.sh: interpreter directive changed from "/bin/sh" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/sh"
/nix/store/lcjv77linw97aqz03i2d8vvbryaqsgqn-prometheus-2.2.1/share/go/src/github.com/prometheus/prometheus/scripts/genproto.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/bash"
/nix/store/lcjv77linw97aqz03i2d8vvbryaqsgqn-prometheus-2.2.1/share/go/src/github.com/prometheus/prometheus/vendor/golang.org/x/sys/unix/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/bash"
/nix/store/lcjv77linw97aqz03i2d8vvbryaqsgqn-prometheus-2.2.1/share/go/src/github.com/prometheus/prometheus/vendor/golang.org/x/sys/unix/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/bash"
/nix/store/lcjv77linw97aqz03i2d8vvbryaqsgqn-prometheus-2.2.1/share/go/src/github.com/prometheus/prometheus/vendor/google.golang.org/appengine/internal/regen.sh: interpreter directive changed from "/bin/bash -e" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/bash -e"
/nix/store/lcjv77linw97aqz03i2d8vvbryaqsgqn-prometheus-2.2.1/share/go/src/github.com/prometheus/prometheus/vendor/google.golang.org/grpc/codegen.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/bash"
/nix/store/lcjv77linw97aqz03i2d8vvbryaqsgqn-prometheus-2.2.1/share/go/src/github.com/prometheus/prometheus/vendor/google.golang.org/grpc/coverage.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/lcjv77linw97aqz03i2d8vvbryaqsgqn-prometheus-2.2.1...
/nix/store/5rs7ymz04l27p9kz1qylycdr7ic7rnmn-prometheus-2.2.1-bin
```
