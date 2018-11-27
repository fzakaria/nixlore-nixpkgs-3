From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [18.09] pdns-recursor: 4.1.7 -> 4.1.8 (security)
Date: Tue, 27 Nov 2018 22:19:24 +0000
Message-ID: <51148.c442239676@nixpkgs.nixlore.dev>
In-Reply-To: <51148@nixpkgs.nixlore.dev>
References: <51148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51148#issuecomment-442239676
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51148&attempt_id=3fa2defe-8f14-4d86-9a31-7dc37137dd31)

Attempted: pdns-recursor

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/yx6bhf72ivlycdmd9pqicx3427s47vaw-pdns-recursor-4.1.8
shrinking /nix/store/yx6bhf72ivlycdmd9pqicx3427s47vaw-pdns-recursor-4.1.8/bin/rec_control
shrinking /nix/store/yx6bhf72ivlycdmd9pqicx3427s47vaw-pdns-recursor-4.1.8/sbin/pdns_recursor
gzipping man pages under /nix/store/yx6bhf72ivlycdmd9pqicx3427s47vaw-pdns-recursor-4.1.8/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/yx6bhf72ivlycdmd9pqicx3427s47vaw-pdns-recursor-4.1.8/bin  /nix/store/yx6bhf72ivlycdmd9pqicx3427s47vaw-pdns-recursor-4.1.8/sbin
patching script interpreter paths in /nix/store/yx6bhf72ivlycdmd9pqicx3427s47vaw-pdns-recursor-4.1.8
checking for references to /build in /nix/store/yx6bhf72ivlycdmd9pqicx3427s47vaw-pdns-recursor-4.1.8...
moving /nix/store/yx6bhf72ivlycdmd9pqicx3427s47vaw-pdns-recursor-4.1.8/sbin/* to /nix/store/yx6bhf72ivlycdmd9pqicx3427s47vaw-pdns-recursor-4.1.8/bin
/nix/store/yx6bhf72ivlycdmd9pqicx3427s47vaw-pdns-recursor-4.1.8
```
