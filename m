From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] http-parser: 2.7.0 -> 2.8.0
Date: Tue, 27 Feb 2018 03:37:02 +0000
Message-ID: <35731.c368736619@nixpkgs.nixlore.dev>
In-Reply-To: <35731@nixpkgs.nixlore.dev>
References: <35731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35731#issuecomment-368736619
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35731&attempt_id=1576a08d-747a-4f93-b59b-4ad34eaa42f2)

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ngjpad116az0ib95brrcj761z4wh5hak-http-parser-2.8.0
shrinking /nix/store/ngjpad116az0ib95brrcj761z4wh5hak-http-parser-2.8.0/lib/libhttp_parser_strict.so
shrinking /nix/store/ngjpad116az0ib95brrcj761z4wh5hak-http-parser-2.8.0/lib/libhttp_parser.so
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/ngjpad116az0ib95brrcj761z4wh5hak-http-parser-2.8.0/lib 
patching script interpreter paths in /nix/store/ngjpad116az0ib95brrcj761z4wh5hak-http-parser-2.8.0
checking for references to /tmp/nix-build-http-parser-2.8.0.drv-0 in /nix/store/ngjpad116az0ib95brrcj761z4wh5hak-http-parser-2.8.0...
/nix/store/ngjpad116az0ib95brrcj761z4wh5hak-http-parser-2.8.0
```
