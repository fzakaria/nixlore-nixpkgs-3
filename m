From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: 7.61.1 -> 7.62.0 (security)
Date: Mon, 12 Nov 2018 18:34:59 +0000
Message-ID: <50279.c437985064@nixpkgs.nixlore.dev>
In-Reply-To: <50279@nixpkgs.nixlore.dev>
References: <50279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50279#issuecomment-437985064
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50279&attempt_id=b21ccc94-9945-4b08-a2a3-ba35ee4153c1)

Attempted: curl

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/zr9m7hngklwzbpxcbn1i5bn9fmcskagz-curl-7.62.0-man
checking for references to /build in /nix/store/zr9m7hngklwzbpxcbn1i5bn9fmcskagz-curl-7.62.0-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/x8qjxxps1b21ly0yd6ymnmi5fjwk4y5q-curl-7.62.0-devdoc
gzipping man pages under /nix/store/x8qjxxps1b21ly0yd6ymnmi5fjwk4y5q-curl-7.62.0-devdoc/share/man/
patching script interpreter paths in /nix/store/x8qjxxps1b21ly0yd6ymnmi5fjwk4y5q-curl-7.62.0-devdoc
checking for references to /build in /nix/store/x8qjxxps1b21ly0yd6ymnmi5fjwk4y5q-curl-7.62.0-devdoc...
shrinking RPATHs of ELF executables and libraries in /nix/store/djzc5iy65m3cmwhakmapa4pdvbdg08i7-curl-7.62.0-debug
patching script interpreter paths in /nix/store/djzc5iy65m3cmwhakmapa4pdvbdg08i7-curl-7.62.0-debug
checking for references to /build in /nix/store/djzc5iy65m3cmwhakmapa4pdvbdg08i7-curl-7.62.0-debug...
/nix/store/ffzgjvcplq2x1mrz7q94nrbikryz9jl5-curl-7.62.0-bin
```
