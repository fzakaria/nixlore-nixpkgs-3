From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xscreensaver: 5.38 -> 5.39
Date: Tue, 17 Apr 2018 04:19:01 +0000
Message-ID: <39032.c381833988@nixpkgs.nixlore.dev>
In-Reply-To: <39032@nixpkgs.nixlore.dev>
References: <39032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39032#issuecomment-381833988
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39032&attempt_id=e009550e-0767-4a82-a199-f57609f944e0)

Attempted: xscreensaver

Partial log (click to expand)
```
shrinking /nix/store/gbzmzb9nq2frp4q1mmz2946gzcx536v3-xscreensaver-5.39/bin/xscreensaver
shrinking /nix/store/gbzmzb9nq2frp4q1mmz2946gzcx536v3-xscreensaver-5.39/bin/xscreensaver-command
shrinking /nix/store/gbzmzb9nq2frp4q1mmz2946gzcx536v3-xscreensaver-5.39/bin/xscreensaver-getimage
gzipping man pages under /nix/store/gbzmzb9nq2frp4q1mmz2946gzcx536v3-xscreensaver-5.39/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/gbzmzb9nq2frp4q1mmz2946gzcx536v3-xscreensaver-5.39/libexec  /nix/store/gbzmzb9nq2frp4q1mmz2946gzcx536v3-xscreensaver-5.39/bin
patching script interpreter paths in /nix/store/gbzmzb9nq2frp4q1mmz2946gzcx536v3-xscreensaver-5.39
/nix/store/gbzmzb9nq2frp4q1mmz2946gzcx536v3-xscreensaver-5.39/libexec/xscreensaver/ljlatest: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/gbzmzb9nq2frp4q1mmz2946gzcx536v3-xscreensaver-5.39...
/nix/store/gbzmzb9nq2frp4q1mmz2946gzcx536v3-xscreensaver-5.39
```
