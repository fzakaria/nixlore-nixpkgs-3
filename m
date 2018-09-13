From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdftag: 1.0.4 -> 1.0.5
Date: Thu, 13 Sep 2018 22:52:31 +0000
Message-ID: <46633.c421177358@nixpkgs.nixlore.dev>
In-Reply-To: <46633@nixpkgs.nixlore.dev>
References: <46633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46633#issuecomment-421177358
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46633&attempt_id=9b9dcaf8-45cf-494e-b8df-8fd2c444ebda)

Attempted: pdftag

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
Wrapping program /nix/store/386xq7cv7s6wc58ydcsvig8iv7ccmida-pdftag-1.0.5/bin/pdftag
shrinking RPATHs of ELF executables and libraries in /nix/store/386xq7cv7s6wc58ydcsvig8iv7ccmida-pdftag-1.0.5
shrinking /nix/store/386xq7cv7s6wc58ydcsvig8iv7ccmida-pdftag-1.0.5/bin/.pdftag-wrapped
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/386xq7cv7s6wc58ydcsvig8iv7ccmida-pdftag-1.0.5/bin
patching script interpreter paths in /nix/store/386xq7cv7s6wc58ydcsvig8iv7ccmida-pdftag-1.0.5
checking for references to /build in /nix/store/386xq7cv7s6wc58ydcsvig8iv7ccmida-pdftag-1.0.5...
/nix/store/386xq7cv7s6wc58ydcsvig8iv7ccmida-pdftag-1.0.5
```
