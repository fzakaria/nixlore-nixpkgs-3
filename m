From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus_1: 1.8.1 -> 1.8.2, fix build
Date: Fri, 18 May 2018 21:22:36 +0000
Message-ID: <40741.c390335940@nixpkgs.nixlore.dev>
In-Reply-To: <40741@nixpkgs.nixlore.dev>
References: <40741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40741#issuecomment-390335940
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40741&attempt_id=09d7bc48-ab3c-4588-9f29-98f1814bee74)

Attempted: prometheus_1

Partial log (click to expand)
```
checking for references to /build in /nix/store/jwsar5q63iplkrh9q3q0n0imixl3lz75-prometheus-1.8.2-bin...
shrinking RPATHs of ELF executables and libraries in /nix/store/bb3ps89q1malb3n8sy0d1dli4if9vpkl-prometheus-1.8.2
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/bb3ps89q1malb3n8sy0d1dli4if9vpkl-prometheus-1.8.2
/nix/store/bb3ps89q1malb3n8sy0d1dli4if9vpkl-prometheus-1.8.2/share/go/src/github.com/prometheus/prometheus/scripts/check_license.sh: interpreter directive changed from "/bin/sh" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/sh"
/nix/store/bb3ps89q1malb3n8sy0d1dli4if9vpkl-prometheus-1.8.2/share/go/src/github.com/prometheus/prometheus/vendor/golang.org/x/sys/unix/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/bash"
/nix/store/bb3ps89q1malb3n8sy0d1dli4if9vpkl-prometheus-1.8.2/share/go/src/github.com/prometheus/prometheus/vendor/golang.org/x/sys/unix/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/bash"
/nix/store/bb3ps89q1malb3n8sy0d1dli4if9vpkl-prometheus-1.8.2/share/go/src/github.com/prometheus/prometheus/vendor/google.golang.org/appengine/internal/regen.sh: interpreter directive changed from "/bin/bash -e" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/bash -e"
checking for references to /build in /nix/store/bb3ps89q1malb3n8sy0d1dli4if9vpkl-prometheus-1.8.2...
/nix/store/jwsar5q63iplkrh9q3q0n0imixl3lz75-prometheus-1.8.2-bin
```
