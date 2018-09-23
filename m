From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnuradio-limesdr: init at 1.0.0-RC
Date: Sun, 23 Sep 2018 00:00:09 +0000
Message-ID: <47176.c423781679@nixpkgs.nixlore.dev>
In-Reply-To: <47176@nixpkgs.nixlore.dev>
References: <47176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47176#issuecomment-423781679
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47176&attempt_id=81f6d2d1-a18b-4f80-bbb7-80a9d010e6b0)

Attempted: gnuradio-limesdr

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/b4zcf1ki60wnnry6jp1zid9j92qh5nyy-gnuradio-limesdr-1.0.0-RC
shrinking /nix/store/b4zcf1ki60wnnry6jp1zid9j92qh5nyy-gnuradio-limesdr-1.0.0-RC/lib/python2.7/site-packages/limesdr/_limesdr_swig.so
shrinking /nix/store/b4zcf1ki60wnnry6jp1zid9j92qh5nyy-gnuradio-limesdr-1.0.0-RC/lib/libgnuradio-limesdr.so
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/b4zcf1ki60wnnry6jp1zid9j92qh5nyy-gnuradio-limesdr-1.0.0-RC/lib
patching script interpreter paths in /nix/store/b4zcf1ki60wnnry6jp1zid9j92qh5nyy-gnuradio-limesdr-1.0.0-RC
checking for references to /build in /nix/store/b4zcf1ki60wnnry6jp1zid9j92qh5nyy-gnuradio-limesdr-1.0.0-RC...
/nix/store/b4zcf1ki60wnnry6jp1zid9j92qh5nyy-gnuradio-limesdr-1.0.0-RC
```
