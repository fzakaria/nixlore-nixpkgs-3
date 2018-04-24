From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maxima-ecl: Disable failing tests
Date: Tue, 24 Apr 2018 09:45:27 +0000
Message-ID: <39398.c383871242@nixpkgs.nixlore.dev>
In-Reply-To: <39398@nixpkgs.nixlore.dev>
References: <39398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39398#issuecomment-383871242
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39398&attempt_id=39cd999d-a066-4558-acfe-461eb98e001e)

Attempted: maxima-ecl

Partial log (click to expand)
```
shrinking /nix/store/l8gljz8wjh8s996j0ygsv08r75kk1vv1-maxima-5.41.0/lib/maxima/5.41.0/binary-ecl/maxima.fas
gzipping man pages under /nix/store/l8gljz8wjh8s996j0ygsv08r75kk1vv1-maxima-5.41.0/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/l8gljz8wjh8s996j0ygsv08r75kk1vv1-maxima-5.41.0/lib  /nix/store/l8gljz8wjh8s996j0ygsv08r75kk1vv1-maxima-5.41.0/libexec  /nix/store/l8gljz8wjh8s996j0ygsv08r75kk1vv1-maxima-5.41.0/bin
patching script interpreter paths in /nix/store/l8gljz8wjh8s996j0ygsv08r75kk1vv1-maxima-5.41.0
/nix/store/l8gljz8wjh8s996j0ygsv08r75kk1vv1-maxima-5.41.0/bin/.maxima-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/l8gljz8wjh8s996j0ygsv08r75kk1vv1-maxima-5.41.0/bin/.rmaxima-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/l8gljz8wjh8s996j0ygsv08r75kk1vv1-maxima-5.41.0/bin/.xmaxima-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/l8gljz8wjh8s996j0ygsv08r75kk1vv1-maxima-5.41.0/libexec/maxima/5.41.0/mgnuplot: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/l8gljz8wjh8s996j0ygsv08r75kk1vv1-maxima-5.41.0...
```
