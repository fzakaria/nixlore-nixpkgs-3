From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fcppt: 2.5.0 -> 2.9.0
Date: Fri, 12 Oct 2018 21:44:29 +0000
Message-ID: <48257.c429471235@nixpkgs.nixlore.dev>
In-Reply-To: <48257@nixpkgs.nixlore.dev>
References: <48257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48257#issuecomment-429471235
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48257&attempt_id=a2fdbbf0-a495-4a5f-915d-56dafafd676d)

Attempted: fcppt

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/sk3npks72l09wcy8kqri35zs8xb64h02-fcppt-2.9.0
shrinking /nix/store/sk3npks72l09wcy8kqri35zs8xb64h02-fcppt-2.9.0/lib/libfcppt_log.so.2.9
shrinking /nix/store/sk3npks72l09wcy8kqri35zs8xb64h02-fcppt-2.9.0/lib/libfcppt_filesystem.so.2.9
shrinking /nix/store/sk3npks72l09wcy8kqri35zs8xb64h02-fcppt-2.9.0/lib/libfcppt_system.so.2.9
shrinking /nix/store/sk3npks72l09wcy8kqri35zs8xb64h02-fcppt-2.9.0/lib/libfcppt_core.so.2.9
shrinking /nix/store/sk3npks72l09wcy8kqri35zs8xb64h02-fcppt-2.9.0/lib/libfcppt_options.so.2.9
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/sk3npks72l09wcy8kqri35zs8xb64h02-fcppt-2.9.0/lib
patching script interpreter paths in /nix/store/sk3npks72l09wcy8kqri35zs8xb64h02-fcppt-2.9.0
checking for references to /build in /nix/store/sk3npks72l09wcy8kqri35zs8xb64h02-fcppt-2.9.0...
```
