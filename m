From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus_1: 1.8.1 -> 1.8.2, fix build
Date: Fri, 18 May 2018 21:23:08 +0000
Message-ID: <40741.c390336065@nixpkgs.nixlore.dev>
In-Reply-To: <40741@nixpkgs.nixlore.dev>
References: <40741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40741#issuecomment-390336065
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40741&attempt_id=5a5380e4-a01d-4d13-a17c-2cafd0d9320c)

Attempted: prometheus_1

Partial log (click to expand)
```
checking for references to /build in /nix/store/9b7lshx4ir4z46vd8533lzbxs0hd0svj-prometheus-1.8.2-bin...
shrinking RPATHs of ELF executables and libraries in /nix/store/f7nl5r0sza6m8xs1snyml161v6y6b4ba-prometheus-1.8.2
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/f7nl5r0sza6m8xs1snyml161v6y6b4ba-prometheus-1.8.2
/nix/store/f7nl5r0sza6m8xs1snyml161v6y6b4ba-prometheus-1.8.2/share/go/src/github.com/prometheus/prometheus/scripts/check_license.sh: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/f7nl5r0sza6m8xs1snyml161v6y6b4ba-prometheus-1.8.2/share/go/src/github.com/prometheus/prometheus/vendor/golang.org/x/sys/unix/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/f7nl5r0sza6m8xs1snyml161v6y6b4ba-prometheus-1.8.2/share/go/src/github.com/prometheus/prometheus/vendor/golang.org/x/sys/unix/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/f7nl5r0sza6m8xs1snyml161v6y6b4ba-prometheus-1.8.2/share/go/src/github.com/prometheus/prometheus/vendor/google.golang.org/appengine/internal/regen.sh: interpreter directive changed from "/bin/bash -e" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash -e"
checking for references to /build in /nix/store/f7nl5r0sza6m8xs1snyml161v6y6b4ba-prometheus-1.8.2...
/nix/store/9b7lshx4ir4z46vd8533lzbxs0hd0svj-prometheus-1.8.2-bin
```
