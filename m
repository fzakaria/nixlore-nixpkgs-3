From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus: 2.1.0 -> 2.2.1
Date: Wed, 11 Apr 2018 05:11:51 +0000
Message-ID: <38334.c380329243@nixpkgs.nixlore.dev>
In-Reply-To: <38334@nixpkgs.nixlore.dev>
References: <38334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38334#issuecomment-380329243
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38334&attempt_id=075e1437-1fa3-4aba-9b59-8baecfd8ed60)

Attempted: prometheus

Partial log (click to expand)
```
checking for references to /build in /nix/store/2ldf8vslc4ikhlqpc3ll428sj14c3qmd-prometheus-1.8.1-bin...
shrinking RPATHs of ELF executables and libraries in /nix/store/c2643fjqil3j14qvgqq7mvh4nhz535ng-prometheus-1.8.1
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/c2643fjqil3j14qvgqq7mvh4nhz535ng-prometheus-1.8.1
/nix/store/c2643fjqil3j14qvgqq7mvh4nhz535ng-prometheus-1.8.1/share/go/src/github.com/prometheus/prometheus/scripts/check_license.sh: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
/nix/store/c2643fjqil3j14qvgqq7mvh4nhz535ng-prometheus-1.8.1/share/go/src/github.com/prometheus/prometheus/vendor/golang.org/x/sys/unix/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
/nix/store/c2643fjqil3j14qvgqq7mvh4nhz535ng-prometheus-1.8.1/share/go/src/github.com/prometheus/prometheus/vendor/golang.org/x/sys/unix/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash"
/nix/store/c2643fjqil3j14qvgqq7mvh4nhz535ng-prometheus-1.8.1/share/go/src/github.com/prometheus/prometheus/vendor/google.golang.org/appengine/internal/regen.sh: interpreter directive changed from "/bin/bash -e" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash -e"
checking for references to /build in /nix/store/c2643fjqil3j14qvgqq7mvh4nhz535ng-prometheus-1.8.1...
/nix/store/2ldf8vslc4ikhlqpc3ll428sj14c3qmd-prometheus-1.8.1-bin
```
