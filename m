From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libraw: 0.18.12 -> 0.19.0
Date: Wed, 04 Jul 2018 05:46:24 +0000
Message-ID: <42988.c402369942@nixpkgs.nixlore.dev>
In-Reply-To: <42988@nixpkgs.nixlore.dev>
References: <42988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42988#issuecomment-402369942
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42988&attempt_id=1799c87f-e58a-4e2f-a73d-c3b86f76f1e5)

Attempted: libraw

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/p1xsirhrfiw8hxlsdzs1cpv14zkyp0lg-libraw-0.19.0-dev
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/p1xsirhrfiw8hxlsdzs1cpv14zkyp0lg-libraw-0.19.0-dev/lib
patching script interpreter paths in /nix/store/p1xsirhrfiw8hxlsdzs1cpv14zkyp0lg-libraw-0.19.0-dev
checking for references to /build in /nix/store/p1xsirhrfiw8hxlsdzs1cpv14zkyp0lg-libraw-0.19.0-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/yd7s55dp6m2xkyqz95xpwlkbziqhka93-libraw-0.19.0-doc
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/yd7s55dp6m2xkyqz95xpwlkbziqhka93-libraw-0.19.0-doc
checking for references to /build in /nix/store/yd7s55dp6m2xkyqz95xpwlkbziqhka93-libraw-0.19.0-doc...
/nix/store/hm11lmikf95b2iddk7pvsq530fzsli61-libraw-0.19.0
```
