From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus_1: 1.8.1 -> 1.8.2, fix build
Date: Fri, 18 May 2018 21:24:03 +0000
Message-ID: <40741.c390336266@nixpkgs.nixlore.dev>
In-Reply-To: <40741@nixpkgs.nixlore.dev>
References: <40741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40741#issuecomment-390336266
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40741&attempt_id=a6bf54f9-d32b-4e79-a71b-dd04390cec5a)

Attempted: prometheus_1

Partial log (click to expand)
```
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/nnmzy1sss30sm56nsvqmdmhj7jizsn5i-prometheus-1.8.2-bin/bin
patching script interpreter paths in /nix/store/nnmzy1sss30sm56nsvqmdmhj7jizsn5i-prometheus-1.8.2-bin
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/nvi0swg5f2000p6vjgfbhxk40nzdiwx6-prometheus-1.8.2
/nix/store/nvi0swg5f2000p6vjgfbhxk40nzdiwx6-prometheus-1.8.2/share/go/src/github.com/prometheus/prometheus/scripts/check_license.sh: interpreter directive changed from "/bin/sh" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/sh"
/nix/store/nvi0swg5f2000p6vjgfbhxk40nzdiwx6-prometheus-1.8.2/share/go/src/github.com/prometheus/prometheus/vendor/golang.org/x/sys/unix/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/nvi0swg5f2000p6vjgfbhxk40nzdiwx6-prometheus-1.8.2/share/go/src/github.com/prometheus/prometheus/vendor/golang.org/x/sys/unix/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/nvi0swg5f2000p6vjgfbhxk40nzdiwx6-prometheus-1.8.2/share/go/src/github.com/prometheus/prometheus/vendor/google.golang.org/appengine/internal/regen.sh: interpreter directive changed from "/bin/bash -e" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash -e"
/nix/store/nnmzy1sss30sm56nsvqmdmhj7jizsn5i-prometheus-1.8.2-bin
```
