From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libwebp: 0.6.1 -> 1.0.0
Date: Tue, 24 Apr 2018 21:16:11 +0000
Message-ID: <39429.c384082701@nixpkgs.nixlore.dev>
In-Reply-To: <39429@nixpkgs.nixlore.dev>
References: <39429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39429#issuecomment-384082701
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39429&attempt_id=ca513d32-4462-4708-a987-9c83a51a349f)

Attempted: libwebp

Partial log (click to expand)
```
shrinking /nix/store/mfnb20kx7vfil8r9ari14zb6641g3l05-libwebp-1.0.0/lib/libwebpdemux.so.2.0.4
shrinking /nix/store/mfnb20kx7vfil8r9ari14zb6641g3l05-libwebp-1.0.0/lib/libwebpmux.so.3.0.2
shrinking /nix/store/mfnb20kx7vfil8r9ari14zb6641g3l05-libwebp-1.0.0/lib/libwebpdecoder.so.3.0.2
shrinking /nix/store/mfnb20kx7vfil8r9ari14zb6641g3l05-libwebp-1.0.0/lib/libwebp.so.7.0.2
gzipping man pages under /nix/store/mfnb20kx7vfil8r9ari14zb6641g3l05-libwebp-1.0.0/share/man/
strip is /nix/store/g6ppn3cjscxg0jw5wcnc7413wwx1fn77-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/mfnb20kx7vfil8r9ari14zb6641g3l05-libwebp-1.0.0/lib  /nix/store/mfnb20kx7vfil8r9ari14zb6641g3l05-libwebp-1.0.0/bin
patching script interpreter paths in /nix/store/mfnb20kx7vfil8r9ari14zb6641g3l05-libwebp-1.0.0
checking for references to /build in /nix/store/mfnb20kx7vfil8r9ari14zb6641g3l05-libwebp-1.0.0...
/nix/store/mfnb20kx7vfil8r9ari14zb6641g3l05-libwebp-1.0.0
```
