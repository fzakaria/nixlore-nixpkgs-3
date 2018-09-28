From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-symbols: unstable-2017-02-06 -> unstable-2018-05-23
Date: Fri, 28 Sep 2018 17:57:53 +0000
Message-ID: <47468.c425517378@nixpkgs.nixlore.dev>
In-Reply-To: <47468@nixpkgs.nixlore.dev>
References: <47468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47468#issuecomment-425517378
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47468&attempt_id=37b5bcfd-21e8-4abf-9ed7-325cd15078eb)

Attempted: go-symbols

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/kgv51n7fcd3qbjwj5qknybdfdij0ksi3-go-symbols-unstable-2018-05-23-bin
shrinking /nix/store/kgv51n7fcd3qbjwj5qknybdfdij0ksi3-go-symbols-unstable-2018-05-23-bin/bin/go-symbols
cannot find section .dynamic
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/kgv51n7fcd3qbjwj5qknybdfdij0ksi3-go-symbols-unstable-2018-05-23-bin/bin
patching script interpreter paths in /nix/store/kgv51n7fcd3qbjwj5qknybdfdij0ksi3-go-symbols-unstable-2018-05-23-bin
checking for references to /build in /nix/store/kgv51n7fcd3qbjwj5qknybdfdij0ksi3-go-symbols-unstable-2018-05-23-bin...
cannot find section .dynamic
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
/nix/store/kgv51n7fcd3qbjwj5qknybdfdij0ksi3-go-symbols-unstable-2018-05-23-bin
```
