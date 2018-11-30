From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trezord: 2.0.24 -> 2.0.25
Date: Fri, 30 Nov 2018 21:08:04 +0000
Message-ID: <51288.c443339863@nixpkgs.nixlore.dev>
In-Reply-To: <51288@nixpkgs.nixlore.dev>
References: <51288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51288#issuecomment-443339863
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51288&attempt_id=809e1f9a-099a-47df-94fa-7426d58856df)

Attempted: trezord

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/i5lhhws6q698hlsrq1pvipwflmhz5xm9-trezord-go-2.0.25-bin
shrinking /nix/store/i5lhhws6q698hlsrq1pvipwflmhz5xm9-trezord-go-2.0.25-bin/bin/trezord-go
strip is /nix/store/6s8dkfj3irwv52cap2hd9k7gaddklfs1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/i5lhhws6q698hlsrq1pvipwflmhz5xm9-trezord-go-2.0.25-bin/bin
patching script interpreter paths in /nix/store/i5lhhws6q698hlsrq1pvipwflmhz5xm9-trezord-go-2.0.25-bin
checking for references to /build/ in /nix/store/i5lhhws6q698hlsrq1pvipwflmhz5xm9-trezord-go-2.0.25-bin...
strip is /nix/store/6s8dkfj3irwv52cap2hd9k7gaddklfs1-binutils-2.30/bin/strip
/nix/store/i5lhhws6q698hlsrq1pvipwflmhz5xm9-trezord-go-2.0.25-bin
```
