From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpd_clientlib: 2.14 -> 2.15
Date: Fri, 07 Sep 2018 01:58:41 +0000
Message-ID: <46258.c419296185@nixpkgs.nixlore.dev>
In-Reply-To: <46258@nixpkgs.nixlore.dev>
References: <46258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46258#issuecomment-419296185
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46258&attempt_id=c5c75c5f-e1ce-44c2-bca7-665408be58fe)

Attempted: mpd_clientlib

Partial log (click to expand)
```
Installing /build/source/vapi/libmpdclient.vapi to /nix/store/ppxp9wn9d0ajn0c8flv1h6gmrzwlzipc-libmpdclient-2.15/share/vala/vapi
Installing /build/source/build/meson-private/libmpdclient.pc to /nix/store/ppxp9wn9d0ajn0c8flv1h6gmrzwlzipc-libmpdclient-2.15/lib/pkgconfig
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ppxp9wn9d0ajn0c8flv1h6gmrzwlzipc-libmpdclient-2.15
shrinking /nix/store/ppxp9wn9d0ajn0c8flv1h6gmrzwlzipc-libmpdclient-2.15/lib/libmpdclient.so.2.15
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ppxp9wn9d0ajn0c8flv1h6gmrzwlzipc-libmpdclient-2.15/lib
patching script interpreter paths in /nix/store/ppxp9wn9d0ajn0c8flv1h6gmrzwlzipc-libmpdclient-2.15
checking for references to /build in /nix/store/ppxp9wn9d0ajn0c8flv1h6gmrzwlzipc-libmpdclient-2.15...
/nix/store/ppxp9wn9d0ajn0c8flv1h6gmrzwlzipc-libmpdclient-2.15
```
