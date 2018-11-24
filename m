From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmtp: 1.1.15 -> 1.1.16
Date: Sat, 24 Nov 2018 19:24:31 +0000
Message-ID: <50988.c441390042@nixpkgs.nixlore.dev>
In-Reply-To: <50988@nixpkgs.nixlore.dev>
References: <50988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50988#issuecomment-441390042
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50988&attempt_id=1bd0b81d-ae83-4920-a0db-c64a29e46ae1)

Attempted: libmtp

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/9vx8bx01lsgkkvyn5hnx8ii2xvaaqg2z-libmtp-1.1.16-dev/lib
patching script interpreter paths in /nix/store/9vx8bx01lsgkkvyn5hnx8ii2xvaaqg2z-libmtp-1.1.16-dev
checking for references to /build in /nix/store/9vx8bx01lsgkkvyn5hnx8ii2xvaaqg2z-libmtp-1.1.16-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/dgbljsgw57dlpamhamclsbs14k38rawv-libmtp-1.1.16
shrinking /nix/store/dgbljsgw57dlpamhamclsbs14k38rawv-libmtp-1.1.16/lib/libmtp.so.9.4.0
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/dgbljsgw57dlpamhamclsbs14k38rawv-libmtp-1.1.16/lib
patching script interpreter paths in /nix/store/dgbljsgw57dlpamhamclsbs14k38rawv-libmtp-1.1.16
checking for references to /build in /nix/store/dgbljsgw57dlpamhamclsbs14k38rawv-libmtp-1.1.16...
/nix/store/mvdcz04krd9dfnjyqw77288sfk8nnfas-libmtp-1.1.16-bin
```
