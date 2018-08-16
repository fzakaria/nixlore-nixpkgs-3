From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grpc: fix darwin build
Date: Thu, 16 Aug 2018 20:23:22 +0000
Message-ID: <45143.c413673051@nixpkgs.nixlore.dev>
In-Reply-To: <45143@nixpkgs.nixlore.dev>
References: <45143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45143#issuecomment-413673051
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45143&attempt_id=42a693a9-f283-4e7b-b190-57174ccc151b)

Attempted: c-ares, grpc

Partial log (click to expand)
```
shrinking /nix/store/9snzrahs51i1yrn37dan3s65asf228sn-grpc-1.10.1/bin/grpc_cpp_plugin
shrinking /nix/store/9snzrahs51i1yrn37dan3s65asf228sn-grpc-1.10.1/bin/grpc_verify_jwt
shrinking /nix/store/9snzrahs51i1yrn37dan3s65asf228sn-grpc-1.10.1/bin/grpc_create_jwt
shrinking /nix/store/9snzrahs51i1yrn37dan3s65asf228sn-grpc-1.10.1/bin/grpc_objective_c_plugin
shrinking /nix/store/9snzrahs51i1yrn37dan3s65asf228sn-grpc-1.10.1/bin/check_epollexclusive
shrinking /nix/store/9snzrahs51i1yrn37dan3s65asf228sn-grpc-1.10.1/lib/libgrpc_csharp_ext.so
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9snzrahs51i1yrn37dan3s65asf228sn-grpc-1.10.1/lib  /nix/store/9snzrahs51i1yrn37dan3s65asf228sn-grpc-1.10.1/bin
patching script interpreter paths in /nix/store/9snzrahs51i1yrn37dan3s65asf228sn-grpc-1.10.1
checking for references to /build in /nix/store/9snzrahs51i1yrn37dan3s65asf228sn-grpc-1.10.1...
```
