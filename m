From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grpc: fix darwin build
Date: Thu, 16 Aug 2018 20:40:42 +0000
Message-ID: <45143.c413677750@nixpkgs.nixlore.dev>
In-Reply-To: <45143@nixpkgs.nixlore.dev>
References: <45143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45143#issuecomment-413677750
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45143&attempt_id=ad8cae2c-4741-40c2-b93f-fb619da8d356)

Attempted: c-ares, grpc

Partial log (click to expand)
```
shrinking /nix/store/4pf6mpz5dwksq3am4ivg832lplhcjdin-grpc-1.10.1/bin/grpc_print_google_default_creds_token
shrinking /nix/store/4pf6mpz5dwksq3am4ivg832lplhcjdin-grpc-1.10.1/bin/grpc_create_jwt
shrinking /nix/store/4pf6mpz5dwksq3am4ivg832lplhcjdin-grpc-1.10.1/bin/check_epollexclusive
shrinking /nix/store/4pf6mpz5dwksq3am4ivg832lplhcjdin-grpc-1.10.1/lib/libgrpc_csharp_ext.so
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4pf6mpz5dwksq3am4ivg832lplhcjdin-grpc-1.10.1/lib  /nix/store/4pf6mpz5dwksq3am4ivg832lplhcjdin-grpc-1.10.1/bin
patching script interpreter paths in /nix/store/4pf6mpz5dwksq3am4ivg832lplhcjdin-grpc-1.10.1
checking for references to /build in /nix/store/4pf6mpz5dwksq3am4ivg832lplhcjdin-grpc-1.10.1...
/nix/store/sm19fsm8r4gpnpfcaswx2nxppallv8pn-c-ares-1.14.0
/nix/store/4pf6mpz5dwksq3am4ivg832lplhcjdin-grpc-1.10.1
```
