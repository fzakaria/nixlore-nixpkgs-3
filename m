From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liblinear: 2.20 -> 2.21
Date: Sat, 13 Oct 2018 09:27:10 +0000
Message-ID: <48304.c429525613@nixpkgs.nixlore.dev>
In-Reply-To: <48304@nixpkgs.nixlore.dev>
References: <48304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48304#issuecomment-429525613
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48304&attempt_id=25ff11a0-c217-405e-adb3-9869467fc046)

Attempted: liblinear

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/6gfi5p5y50ihv6n32hkl0xlfw7hlilaa-liblinear-2.21
shrinking /nix/store/6gfi5p5y50ihv6n32hkl0xlfw7hlilaa-liblinear-2.21/bin/liblinear-predict
shrinking /nix/store/6gfi5p5y50ihv6n32hkl0xlfw7hlilaa-liblinear-2.21/bin/liblinear-train
shrinking /nix/store/6gfi5p5y50ihv6n32hkl0xlfw7hlilaa-liblinear-2.21/lib/liblinear.3.so
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6gfi5p5y50ihv6n32hkl0xlfw7hlilaa-liblinear-2.21/lib  /nix/store/6gfi5p5y50ihv6n32hkl0xlfw7hlilaa-liblinear-2.21/bin
patching script interpreter paths in /nix/store/6gfi5p5y50ihv6n32hkl0xlfw7hlilaa-liblinear-2.21
checking for references to /build in /nix/store/6gfi5p5y50ihv6n32hkl0xlfw7hlilaa-liblinear-2.21...
/nix/store/6gfi5p5y50ihv6n32hkl0xlfw7hlilaa-liblinear-2.21
```
