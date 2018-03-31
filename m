From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go_1_10: 1.10 -> 1.10.1, g_1_9: 1.9.4 -> 1.9.5
Date: Sat, 31 Mar 2018 16:26:49 +0000
Message-ID: <38233.c377705019@nixpkgs.nixlore.dev>
In-Reply-To: <38233@nixpkgs.nixlore.dev>
References: <38233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38233#issuecomment-377705019
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38233&attempt_id=bbd4ce09-e49a-4133-8084-0132e1feff2d)

Attempted: gopass, docker, prometheus

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/lfr4ggr3j1v1ccyf9ww7vhvigw69i93i-prometheus-1.8.1-bin
strip is /nix/store/0fzpxnsanc02i4jsb1yhchjp4p62b2n3-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/cc209m56g48x1mx132fv1fhvjq1sjpcf-prometheus-1.8.1
/nix/store/cc209m56g48x1mx132fv1fhvjq1sjpcf-prometheus-1.8.1/share/go/src/github.com/prometheus/prometheus/scripts/check_license.sh: interpreter directive changed from "/bin/sh" to "/nix/store/x030a63qdilnv02pkivfjg44pdxsh5km-bash-4.4-p19/bin/sh"
/nix/store/cc209m56g48x1mx132fv1fhvjq1sjpcf-prometheus-1.8.1/share/go/src/github.com/prometheus/prometheus/vendor/google.golang.org/appengine/internal/regen.sh: interpreter directive changed from "/bin/bash -e" to "/nix/store/x030a63qdilnv02pkivfjg44pdxsh5km-bash-4.4-p19/bin/bash -e"
/nix/store/cc209m56g48x1mx132fv1fhvjq1sjpcf-prometheus-1.8.1/share/go/src/github.com/prometheus/prometheus/vendor/golang.org/x/sys/unix/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/x030a63qdilnv02pkivfjg44pdxsh5km-bash-4.4-p19/bin/bash"
/nix/store/cc209m56g48x1mx132fv1fhvjq1sjpcf-prometheus-1.8.1/share/go/src/github.com/prometheus/prometheus/vendor/golang.org/x/sys/unix/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/x030a63qdilnv02pkivfjg44pdxsh5km-bash-4.4-p19/bin/bash"
/nix/store/zwbg2v2chcksq201nzfa5jl6kd199nx4-gopass-1.6.11-bin
/nix/store/rhn5mn4zphwfv131cvkx01wk6q61xwyp-docker-18.03.0-ce
/nix/store/lfr4ggr3j1v1ccyf9ww7vhvigw69i93i-prometheus-1.8.1-bin
```
