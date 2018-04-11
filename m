From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grpc: 1.10.0 -> 1.10.1
Date: Wed, 11 Apr 2018 06:42:09 +0000
Message-ID: <38728.c380344558@nixpkgs.nixlore.dev>
In-Reply-To: <38728@nixpkgs.nixlore.dev>
References: <38728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38728#issuecomment-380344558
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38728&attempt_id=472938b6-e5b6-48e1-96c3-31da04f932df)

Attempted: grpc

Partial log (click to expand)
```
shrinking /nix/store/xjn87v0ac7q5y2a2z1gp45ykbhfnykp7-grpc-1.10.1/bin/grpc_cpp_plugin
shrinking /nix/store/xjn87v0ac7q5y2a2z1gp45ykbhfnykp7-grpc-1.10.1/bin/grpc_verify_jwt
shrinking /nix/store/xjn87v0ac7q5y2a2z1gp45ykbhfnykp7-grpc-1.10.1/bin/grpc_print_google_default_creds_token
shrinking /nix/store/xjn87v0ac7q5y2a2z1gp45ykbhfnykp7-grpc-1.10.1/bin/grpc_create_jwt
shrinking /nix/store/xjn87v0ac7q5y2a2z1gp45ykbhfnykp7-grpc-1.10.1/bin/check_epollexclusive
shrinking /nix/store/xjn87v0ac7q5y2a2z1gp45ykbhfnykp7-grpc-1.10.1/lib/libgrpc_csharp_ext.so
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/xjn87v0ac7q5y2a2z1gp45ykbhfnykp7-grpc-1.10.1/lib  /nix/store/xjn87v0ac7q5y2a2z1gp45ykbhfnykp7-grpc-1.10.1/bin
patching script interpreter paths in /nix/store/xjn87v0ac7q5y2a2z1gp45ykbhfnykp7-grpc-1.10.1
checking for references to /build in /nix/store/xjn87v0ac7q5y2a2z1gp45ykbhfnykp7-grpc-1.10.1...
```
