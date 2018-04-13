From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yaws: 2.0.4 -> 2.0.5
Date: Fri, 13 Apr 2018 05:30:30 +0000
Message-ID: <38888.c381028128@nixpkgs.nixlore.dev>
In-Reply-To: <38888@nixpkgs.nixlore.dev>
References: <38888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38888#issuecomment-381028128
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38888&attempt_id=e15d477c-5a14-43bd-b4d0-57c68584c2d9)

Attempted: yaws

Partial log (click to expand)
```
shrinking /nix/store/jyan70fmxqlifcsfk6zidpbapjnclw8g-yaws-2.0.5/lib/yaws-2.0.5/priv/lib/setuid_drv.so
shrinking /nix/store/jyan70fmxqlifcsfk6zidpbapjnclw8g-yaws-2.0.5/lib/yaws-2.0.5/priv/lib/yaws_sendfile_drv.so
shrinking /nix/store/jyan70fmxqlifcsfk6zidpbapjnclw8g-yaws-2.0.5/lib/yaws-2.0.5/priv/epam
gzipping man pages under /nix/store/jyan70fmxqlifcsfk6zidpbapjnclw8g-yaws-2.0.5/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jyan70fmxqlifcsfk6zidpbapjnclw8g-yaws-2.0.5/lib  /nix/store/jyan70fmxqlifcsfk6zidpbapjnclw8g-yaws-2.0.5/bin 
patching script interpreter paths in /nix/store/jyan70fmxqlifcsfk6zidpbapjnclw8g-yaws-2.0.5
/nix/store/jyan70fmxqlifcsfk6zidpbapjnclw8g-yaws-2.0.5/bin/yaws: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/jyan70fmxqlifcsfk6zidpbapjnclw8g-yaws-2.0.5...
/nix/store/jyan70fmxqlifcsfk6zidpbapjnclw8g-yaws-2.0.5
```
