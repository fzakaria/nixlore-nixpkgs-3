From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus: correctly set version information
Date: Wed, 16 May 2018 22:02:26 +0000
Message-ID: <40617.c389680095@nixpkgs.nixlore.dev>
In-Reply-To: <40617@nixpkgs.nixlore.dev>
References: <40617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40617#issuecomment-389680095
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40617&attempt_id=8df992bf-3384-458d-980c-649cbc577146)

Attempted: prometheus_2

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/x1a8cy5lvkvb58f7p3cdy64362cfzypc-prometheus-2.2.1
/nix/store/x1a8cy5lvkvb58f7p3cdy64362cfzypc-prometheus-2.2.1/share/go/src/github.com/prometheus/prometheus/scripts/check_license.sh: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/x1a8cy5lvkvb58f7p3cdy64362cfzypc-prometheus-2.2.1/share/go/src/github.com/prometheus/prometheus/scripts/genproto.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/x1a8cy5lvkvb58f7p3cdy64362cfzypc-prometheus-2.2.1/share/go/src/github.com/prometheus/prometheus/vendor/golang.org/x/sys/unix/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/x1a8cy5lvkvb58f7p3cdy64362cfzypc-prometheus-2.2.1/share/go/src/github.com/prometheus/prometheus/vendor/golang.org/x/sys/unix/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/x1a8cy5lvkvb58f7p3cdy64362cfzypc-prometheus-2.2.1/share/go/src/github.com/prometheus/prometheus/vendor/google.golang.org/grpc/codegen.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/x1a8cy5lvkvb58f7p3cdy64362cfzypc-prometheus-2.2.1/share/go/src/github.com/prometheus/prometheus/vendor/google.golang.org/grpc/coverage.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/x1a8cy5lvkvb58f7p3cdy64362cfzypc-prometheus-2.2.1/share/go/src/github.com/prometheus/prometheus/vendor/google.golang.org/appengine/internal/regen.sh: interpreter directive changed from "/bin/bash -e" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash -e"
checking for references to /build in /nix/store/x1a8cy5lvkvb58f7p3cdy64362cfzypc-prometheus-2.2.1...
/nix/store/7rp38qfban62lxigamynxk2956z8zfdp-prometheus-2.2.1-bin
```
