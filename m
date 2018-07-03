From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gauche: 0.9.5 -> 0.9.6
Date: Tue, 03 Jul 2018 16:24:48 +0000
Message-ID: <42919.c402215437@nixpkgs.nixlore.dev>
In-Reply-To: <42919@nixpkgs.nixlore.dev>
References: <42919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42919#issuecomment-402215437
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42919&attempt_id=15a75398-9ecc-4ccf-89c4-2290c399ef73)

Attempted: gauche

Partial log (click to expand)
```
shrinking /nix/store/73dgw1lzxlv043pr77xmixbr869cdakw-gauche-0.9.6/lib/gauche-0.9/0.9.6/x86_64-pc-linux-gnu/gauche--threads.so
shrinking /nix/store/73dgw1lzxlv043pr77xmixbr869cdakw-gauche-0.9.6/lib/gauche-0.9/0.9.6/x86_64-pc-linux-gnu/binary--io.so
shrinking /nix/store/73dgw1lzxlv043pr77xmixbr869cdakw-gauche-0.9.6/lib/gauche-0.9/0.9.6/x86_64-pc-linux-gnu/rfc--mime.so
shrinking /nix/store/73dgw1lzxlv043pr77xmixbr869cdakw-gauche-0.9.6/lib/gauche-0.9/0.9.6/x86_64-pc-linux-gnu/gauche--unicode.so
gzipping man pages under /nix/store/73dgw1lzxlv043pr77xmixbr869cdakw-gauche-0.9.6/share/man/
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/73dgw1lzxlv043pr77xmixbr869cdakw-gauche-0.9.6/lib  /nix/store/73dgw1lzxlv043pr77xmixbr869cdakw-gauche-0.9.6/bin
patching script interpreter paths in /nix/store/73dgw1lzxlv043pr77xmixbr869cdakw-gauche-0.9.6
checking for references to /build in /nix/store/73dgw1lzxlv043pr77xmixbr869cdakw-gauche-0.9.6...
/nix/store/73dgw1lzxlv043pr77xmixbr869cdakw-gauche-0.9.6
```
