From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus: correctly set version information
Date: Wed, 16 May 2018 21:53:29 +0000
Message-ID: <40617.c389677907@nixpkgs.nixlore.dev>
In-Reply-To: <40617@nixpkgs.nixlore.dev>
References: <40617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40617#issuecomment-389677907
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40617&attempt_id=26e6d02f-bfd0-4f6a-a558-fb882485967c)

Attempted: prometheus

Partial log (click to expand)
```
checking for references to /build in /nix/store/fsi46ndgwj8p05pgywkdma6pvnpbibzv-prometheus-1.8.1-bin...
shrinking RPATHs of ELF executables and libraries in /nix/store/nxnz4zjm8h31i4fzpawqk15c487b90h4-prometheus-1.8.1
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/nxnz4zjm8h31i4fzpawqk15c487b90h4-prometheus-1.8.1
/nix/store/nxnz4zjm8h31i4fzpawqk15c487b90h4-prometheus-1.8.1/share/go/src/github.com/prometheus/prometheus/scripts/check_license.sh: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/nxnz4zjm8h31i4fzpawqk15c487b90h4-prometheus-1.8.1/share/go/src/github.com/prometheus/prometheus/vendor/golang.org/x/sys/unix/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/nxnz4zjm8h31i4fzpawqk15c487b90h4-prometheus-1.8.1/share/go/src/github.com/prometheus/prometheus/vendor/golang.org/x/sys/unix/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/nxnz4zjm8h31i4fzpawqk15c487b90h4-prometheus-1.8.1/share/go/src/github.com/prometheus/prometheus/vendor/google.golang.org/appengine/internal/regen.sh: interpreter directive changed from "/bin/bash -e" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash -e"
checking for references to /build in /nix/store/nxnz4zjm8h31i4fzpawqk15c487b90h4-prometheus-1.8.1...
/nix/store/fsi46ndgwj8p05pgywkdma6pvnpbibzv-prometheus-1.8.1-bin
```
