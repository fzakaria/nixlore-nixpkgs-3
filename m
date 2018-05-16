From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus: correctly set version information
Date: Wed, 16 May 2018 21:55:24 +0000
Message-ID: <40617.c389678389@nixpkgs.nixlore.dev>
In-Reply-To: <40617@nixpkgs.nixlore.dev>
References: <40617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40617#issuecomment-389678389
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40617&attempt_id=e1b690a1-e4be-427f-b016-aced0a92e04e)

Attempted: prometheus

Partial log (click to expand)
```
checking for references to /build in /nix/store/py459walsjsb22ywcxyc1i5rs08a50l2-prometheus-1.8.1-bin...
shrinking RPATHs of ELF executables and libraries in /nix/store/529q0j1rzcip6gblwwfbkva764bp5x5p-prometheus-1.8.1
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/529q0j1rzcip6gblwwfbkva764bp5x5p-prometheus-1.8.1
/nix/store/529q0j1rzcip6gblwwfbkva764bp5x5p-prometheus-1.8.1/share/go/src/github.com/prometheus/prometheus/scripts/check_license.sh: interpreter directive changed from "/bin/sh" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/sh"
/nix/store/529q0j1rzcip6gblwwfbkva764bp5x5p-prometheus-1.8.1/share/go/src/github.com/prometheus/prometheus/vendor/golang.org/x/sys/unix/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/bash"
/nix/store/529q0j1rzcip6gblwwfbkva764bp5x5p-prometheus-1.8.1/share/go/src/github.com/prometheus/prometheus/vendor/golang.org/x/sys/unix/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/bash"
/nix/store/529q0j1rzcip6gblwwfbkva764bp5x5p-prometheus-1.8.1/share/go/src/github.com/prometheus/prometheus/vendor/google.golang.org/appengine/internal/regen.sh: interpreter directive changed from "/bin/bash -e" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/bash -e"
checking for references to /build in /nix/store/529q0j1rzcip6gblwwfbkva764bp5x5p-prometheus-1.8.1...
/nix/store/py459walsjsb22ywcxyc1i5rs08a50l2-prometheus-1.8.1-bin
```
