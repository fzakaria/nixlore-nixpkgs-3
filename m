From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simplescreenrecorder: 0.3.10 -> 0.3.11
Date: Wed, 23 May 2018 02:31:35 +0000
Message-ID: <40951.c391200891@nixpkgs.nixlore.dev>
In-Reply-To: <40951@nixpkgs.nixlore.dev>
References: <40951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40951#issuecomment-391200891
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40951&attempt_id=854cd83b-937c-4675-907f-f0ff7d2d87c5)

Attempted: simplescreenrecorder

Partial log (click to expand)
```
shrinking /nix/store/kh0276ghvwidgrav1njh2p4lc6hfk115-simplescreenrecorder-0.3.11/bin/simplescreenrecorder
shrinking /nix/store/kh0276ghvwidgrav1njh2p4lc6hfk115-simplescreenrecorder-0.3.11/lib/libssr-glinject.so
gzipping man pages under /nix/store/kh0276ghvwidgrav1njh2p4lc6hfk115-simplescreenrecorder-0.3.11/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/kh0276ghvwidgrav1njh2p4lc6hfk115-simplescreenrecorder-0.3.11/lib  /nix/store/kh0276ghvwidgrav1njh2p4lc6hfk115-simplescreenrecorder-0.3.11/bin
patching script interpreter paths in /nix/store/kh0276ghvwidgrav1njh2p4lc6hfk115-simplescreenrecorder-0.3.11
/nix/store/kh0276ghvwidgrav1njh2p4lc6hfk115-simplescreenrecorder-0.3.11/bin/ssr-glinject: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/kh0276ghvwidgrav1njh2p4lc6hfk115-simplescreenrecorder-0.3.11...
/nix/store/kh0276ghvwidgrav1njh2p4lc6hfk115-simplescreenrecorder-0.3.11
postPatchMkspecs
```
