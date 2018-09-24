From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvm7: update sanitizer patch to fix w/musl
Date: Mon, 24 Sep 2018 16:38:47 +0000
Message-ID: <47281.c424041526@nixpkgs.nixlore.dev>
In-Reply-To: <47281@nixpkgs.nixlore.dev>
References: <47281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47281#issuecomment-424041526
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47281&attempt_id=ccfb3489-6d6b-4286-8127-bc6fd84381bc)

Attempted: libpfm

Partial log (click to expand)
```
make[1]: Leaving directory '/build/libpfm-4.10.1/docs'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/m6mv9cadandwzcz7p99xmb4gpanbbdxg-libpfm-4.10.1
shrinking /nix/store/m6mv9cadandwzcz7p99xmb4gpanbbdxg-libpfm-4.10.1/lib/libpfm.so.4.10.1
gzipping man pages under /nix/store/m6mv9cadandwzcz7p99xmb4gpanbbdxg-libpfm-4.10.1/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/m6mv9cadandwzcz7p99xmb4gpanbbdxg-libpfm-4.10.1/lib
patching script interpreter paths in /nix/store/m6mv9cadandwzcz7p99xmb4gpanbbdxg-libpfm-4.10.1
checking for references to /build in /nix/store/m6mv9cadandwzcz7p99xmb4gpanbbdxg-libpfm-4.10.1...
/nix/store/m6mv9cadandwzcz7p99xmb4gpanbbdxg-libpfm-4.10.1
```
