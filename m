From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus: 2.1.0 -> 2.2.1
Date: Wed, 11 Apr 2018 05:23:43 +0000
Message-ID: <38334.c380331005@nixpkgs.nixlore.dev>
In-Reply-To: <38334@nixpkgs.nixlore.dev>
References: <38334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38334#issuecomment-380331005
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38334&attempt_id=40a1293a-ae39-4c6a-91d5-636208a6a62c)

Attempted: prometheus

Partial log (click to expand)
```
strip is /nix/store/0fzpxnsanc02i4jsb1yhchjp4p62b2n3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/qwaklclhdwwl5snjknn3cx51ilwgjl42-prometheus-1.8.1-bin/bin
patching script interpreter paths in /nix/store/qwaklclhdwwl5snjknn3cx51ilwgjl42-prometheus-1.8.1-bin
strip is /nix/store/0fzpxnsanc02i4jsb1yhchjp4p62b2n3-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/cc2dhsg3dmc8a3y40p5ma7gha5mgig30-prometheus-1.8.1
/nix/store/cc2dhsg3dmc8a3y40p5ma7gha5mgig30-prometheus-1.8.1/share/go/src/github.com/prometheus/prometheus/scripts/check_license.sh: interpreter directive changed from "/bin/sh" to "/nix/store/x030a63qdilnv02pkivfjg44pdxsh5km-bash-4.4-p19/bin/sh"
/nix/store/cc2dhsg3dmc8a3y40p5ma7gha5mgig30-prometheus-1.8.1/share/go/src/github.com/prometheus/prometheus/vendor/google.golang.org/appengine/internal/regen.sh: interpreter directive changed from "/bin/bash -e" to "/nix/store/x030a63qdilnv02pkivfjg44pdxsh5km-bash-4.4-p19/bin/bash -e"
/nix/store/cc2dhsg3dmc8a3y40p5ma7gha5mgig30-prometheus-1.8.1/share/go/src/github.com/prometheus/prometheus/vendor/golang.org/x/sys/unix/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/x030a63qdilnv02pkivfjg44pdxsh5km-bash-4.4-p19/bin/bash"
/nix/store/cc2dhsg3dmc8a3y40p5ma7gha5mgig30-prometheus-1.8.1/share/go/src/github.com/prometheus/prometheus/vendor/golang.org/x/sys/unix/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/x030a63qdilnv02pkivfjg44pdxsh5km-bash-4.4-p19/bin/bash"
/nix/store/qwaklclhdwwl5snjknn3cx51ilwgjl42-prometheus-1.8.1-bin
```
