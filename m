From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noti: fix darwin build
Date: Wed, 19 Sep 2018 07:30:58 +0000
Message-ID: <46877.c422689719@nixpkgs.nixlore.dev>
In-Reply-To: <46877@nixpkgs.nixlore.dev>
References: <46877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46877#issuecomment-422689719
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46877&attempt_id=c984ec4b-d9e1-411a-b452-6632d5a8aea2)

Attempted: noti

Partial log (click to expand)
```
Removing empty /nix/store/1ds6815d97jq6vwc106c5rc7ry5y2kws-noti-3.1.0/share/ and (possibly) its parents
shrinking RPATHs of ELF executables and libraries in /nix/store/vrg4mkv0rfir704p8lvfq1xk3rh1ba3x-noti-3.1.0-bin
shrinking /nix/store/vrg4mkv0rfir704p8lvfq1xk3rh1ba3x-noti-3.1.0-bin/bin/noti
gzipping man pages under /nix/store/vrg4mkv0rfir704p8lvfq1xk3rh1ba3x-noti-3.1.0-bin/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vrg4mkv0rfir704p8lvfq1xk3rh1ba3x-noti-3.1.0-bin/bin
patching script interpreter paths in /nix/store/vrg4mkv0rfir704p8lvfq1xk3rh1ba3x-noti-3.1.0-bin
checking for references to /build in /nix/store/vrg4mkv0rfir704p8lvfq1xk3rh1ba3x-noti-3.1.0-bin...
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
/nix/store/vrg4mkv0rfir704p8lvfq1xk3rh1ba3x-noti-3.1.0-bin
```
