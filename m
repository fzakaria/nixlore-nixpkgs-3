From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grpc: 1.10.0 -> 1.10.1
Date: Wed, 11 Apr 2018 06:40:53 +0000
Message-ID: <38728.c380344295@nixpkgs.nixlore.dev>
In-Reply-To: <38728@nixpkgs.nixlore.dev>
References: <38728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38728#issuecomment-380344295
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38728&attempt_id=f74c3a7e-16af-4190-83fe-7e7abdb1fef8)

Attempted: grpc

Partial log (click to expand)
```
shrinking /nix/store/w2ilavnccdbnkb9dzh3md863fqmdjdbw-grpc-1.10.1/bin/grpc_cpp_plugin
shrinking /nix/store/w2ilavnccdbnkb9dzh3md863fqmdjdbw-grpc-1.10.1/bin/grpc_verify_jwt
shrinking /nix/store/w2ilavnccdbnkb9dzh3md863fqmdjdbw-grpc-1.10.1/bin/grpc_create_jwt
shrinking /nix/store/w2ilavnccdbnkb9dzh3md863fqmdjdbw-grpc-1.10.1/bin/grpc_print_google_default_creds_token
shrinking /nix/store/w2ilavnccdbnkb9dzh3md863fqmdjdbw-grpc-1.10.1/bin/gen_legal_metadata_characters
shrinking /nix/store/w2ilavnccdbnkb9dzh3md863fqmdjdbw-grpc-1.10.1/lib/libgrpc_csharp_ext.so
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/w2ilavnccdbnkb9dzh3md863fqmdjdbw-grpc-1.10.1/lib  /nix/store/w2ilavnccdbnkb9dzh3md863fqmdjdbw-grpc-1.10.1/bin
patching script interpreter paths in /nix/store/w2ilavnccdbnkb9dzh3md863fqmdjdbw-grpc-1.10.1
checking for references to /tmp/nix-build-grpc-1.10.1.drv-0 in /nix/store/w2ilavnccdbnkb9dzh3md863fqmdjdbw-grpc-1.10.1...
```
