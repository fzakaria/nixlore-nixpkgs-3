From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ntl: darwin support
Date: Mon, 13 Aug 2018 21:48:01 +0000
Message-ID: <44995.c412676546@nixpkgs.nixlore.dev>
In-Reply-To: <44995@nixpkgs.nixlore.dev>
References: <44995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44995#issuecomment-412676546
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44995&attempt_id=dc4a569b-436c-42ba-af09-1b39c0e076af)

Attempted: ntl

Partial log (click to expand)
```
more information, such as the ld(1) and ld.so(8) manual pages.
----------------------------------------------------------------------
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/kgly1rzyvfg25gdlqrgsgzqdpajighd1-ntl-11.2.1
shrinking /nix/store/kgly1rzyvfg25gdlqrgsgzqdpajighd1-ntl-11.2.1/lib/libntl.so.38.0.0
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/kgly1rzyvfg25gdlqrgsgzqdpajighd1-ntl-11.2.1/lib
patching script interpreter paths in /nix/store/kgly1rzyvfg25gdlqrgsgzqdpajighd1-ntl-11.2.1
checking for references to /build in /nix/store/kgly1rzyvfg25gdlqrgsgzqdpajighd1-ntl-11.2.1...
/nix/store/kgly1rzyvfg25gdlqrgsgzqdpajighd1-ntl-11.2.1
```
