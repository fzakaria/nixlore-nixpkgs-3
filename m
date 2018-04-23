From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ecl: Use boehmgc
Date: Mon, 23 Apr 2018 23:23:03 +0000
Message-ID: <39391.c383753266@nixpkgs.nixlore.dev>
In-Reply-To: <39391@nixpkgs.nixlore.dev>
References: <39391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39391#issuecomment-383753266
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39391&attempt_id=3170f594-3f78-42c8-996c-420d0a1e87ca)

Attempted: maxima-ecl

Partial log (click to expand)
```
shrinking /nix/store/yh3fx7wqj7l3jc5kal5wcf3la4nxzk3l-maxima-5.41.0/lib/maxima/5.41.0/binary-ecl/maxima.fas
gzipping man pages under /nix/store/yh3fx7wqj7l3jc5kal5wcf3la4nxzk3l-maxima-5.41.0/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/yh3fx7wqj7l3jc5kal5wcf3la4nxzk3l-maxima-5.41.0/lib  /nix/store/yh3fx7wqj7l3jc5kal5wcf3la4nxzk3l-maxima-5.41.0/libexec  /nix/store/yh3fx7wqj7l3jc5kal5wcf3la4nxzk3l-maxima-5.41.0/bin
patching script interpreter paths in /nix/store/yh3fx7wqj7l3jc5kal5wcf3la4nxzk3l-maxima-5.41.0
/nix/store/yh3fx7wqj7l3jc5kal5wcf3la4nxzk3l-maxima-5.41.0/bin/.maxima-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/yh3fx7wqj7l3jc5kal5wcf3la4nxzk3l-maxima-5.41.0/bin/.rmaxima-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/yh3fx7wqj7l3jc5kal5wcf3la4nxzk3l-maxima-5.41.0/bin/.xmaxima-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/yh3fx7wqj7l3jc5kal5wcf3la4nxzk3l-maxima-5.41.0/libexec/maxima/5.41.0/mgnuplot: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/yh3fx7wqj7l3jc5kal5wcf3la4nxzk3l-maxima-5.41.0...
```
