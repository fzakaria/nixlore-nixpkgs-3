From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpd_clientlib: 2.13 -> 2.14
Date: Wed, 21 Mar 2018 20:29:56 +0000
Message-ID: <37477.c375085086@nixpkgs.nixlore.dev>
In-Reply-To: <37477@nixpkgs.nixlore.dev>
References: <37477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37477#issuecomment-375085086
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37477&attempt_id=e62fd6ed-bcab-454a-9f6f-38c3395b6d3f)

Attempted: mpd_clientlib

Partial log (click to expand)
```
Installing /build/source/vapi/libmpdclient.vapi to /nix/store/8q00s6prlgljs1imp7r40rq3jyafzlhc-libmpdclient-2.14/share/vala/vapi
Installing /build/source/build/meson-private/libmpdclient.pc to /nix/store/8q00s6prlgljs1imp7r40rq3jyafzlhc-libmpdclient-2.14/lib/pkgconfig
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/8q00s6prlgljs1imp7r40rq3jyafzlhc-libmpdclient-2.14
shrinking /nix/store/8q00s6prlgljs1imp7r40rq3jyafzlhc-libmpdclient-2.14/lib/libmpdclient.so.2.14
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/8q00s6prlgljs1imp7r40rq3jyafzlhc-libmpdclient-2.14/lib
patching script interpreter paths in /nix/store/8q00s6prlgljs1imp7r40rq3jyafzlhc-libmpdclient-2.14
checking for references to /build in /nix/store/8q00s6prlgljs1imp7r40rq3jyafzlhc-libmpdclient-2.14...
/nix/store/8q00s6prlgljs1imp7r40rq3jyafzlhc-libmpdclient-2.14
```
