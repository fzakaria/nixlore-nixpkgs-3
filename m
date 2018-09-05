From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpv: Added flag for cddaSupport to play Audio CDs
Date: Wed, 05 Sep 2018 16:09:48 +0000
Message-ID: <46035.c418788618@nixpkgs.nixlore.dev>
In-Reply-To: <46035@nixpkgs.nixlore.dev>
References: <46035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46035#issuecomment-418788618
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46035&attempt_id=ec307a5c-b8b5-4e8c-8f7a-5be740febb3e)

Attempted: mpv

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/83jmd0ji7zf3j0bqhm69rh5s1vjqdqx8-mpv-0.29.0
shrinking /nix/store/83jmd0ji7zf3j0bqhm69rh5s1vjqdqx8-mpv-0.29.0/bin/.mpv-wrapped
shrinking /nix/store/83jmd0ji7zf3j0bqhm69rh5s1vjqdqx8-mpv-0.29.0/lib/libmpv.so.1.101.0
gzipping man pages under /nix/store/83jmd0ji7zf3j0bqhm69rh5s1vjqdqx8-mpv-0.29.0/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/83jmd0ji7zf3j0bqhm69rh5s1vjqdqx8-mpv-0.29.0/lib  /nix/store/83jmd0ji7zf3j0bqhm69rh5s1vjqdqx8-mpv-0.29.0/bin
patching script interpreter paths in /nix/store/83jmd0ji7zf3j0bqhm69rh5s1vjqdqx8-mpv-0.29.0
checking for references to /build in /nix/store/83jmd0ji7zf3j0bqhm69rh5s1vjqdqx8-mpv-0.29.0...
/nix/store/83jmd0ji7zf3j0bqhm69rh5s1vjqdqx8-mpv-0.29.0
```
