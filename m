From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unbound: 1.7.3 -> 1.8.0
Date: Thu, 20 Sep 2018 09:08:50 +0000
Message-ID: <46938.c423104582@nixpkgs.nixlore.dev>
In-Reply-To: <46938@nixpkgs.nixlore.dev>
References: <46938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46938#issuecomment-423104582
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46938&attempt_id=e03b2e30-78ff-4e05-9061-c800d490a102)

Attempted: unbound

Partial log (click to expand)
```
strip is /nix/store/842p712rvbhidp5bzvd5q9dkjpxrnhid-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1m0zzs8h856z2fpbxxvwmvrrkkflanq1-unbound-1.8.0-lib/lib
patching script interpreter paths in /nix/store/1m0zzs8h856z2fpbxxvwmvrrkkflanq1-unbound-1.8.0-lib
checking for references to /build in /nix/store/1m0zzs8h856z2fpbxxvwmvrrkkflanq1-unbound-1.8.0-lib...
shrinking RPATHs of ELF executables and libraries in /nix/store/ll6ny2ddn5cxwpvmp8bj1n01rvlslp5y-unbound-1.8.0-man
gzipping man pages under /nix/store/ll6ny2ddn5cxwpvmp8bj1n01rvlslp5y-unbound-1.8.0-man/share/man/
strip is /nix/store/842p712rvbhidp5bzvd5q9dkjpxrnhid-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/ll6ny2ddn5cxwpvmp8bj1n01rvlslp5y-unbound-1.8.0-man
checking for references to /build in /nix/store/ll6ny2ddn5cxwpvmp8bj1n01rvlslp5y-unbound-1.8.0-man...
/nix/store/xjnjycji46dx5nxn6lr48il0wsirs4q9-unbound-1.8.0
```
