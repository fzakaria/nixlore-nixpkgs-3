From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grpc: 1.8.3 -> 1.9.1
Date: Tue, 13 Feb 2018 05:18:20 +0000
Message-ID: <34918.c365153929@nixpkgs.nixlore.dev>
In-Reply-To: <34918@nixpkgs.nixlore.dev>
References: <34918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34918#issuecomment-365153929
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34918&attempt_id=ea4e59e5-2360-4239-8ed7-35b3319c94d0)

Partial log (click to expand)
```
shrinking /nix/store/vzyv3j6cln3kkx19ba1h8k7n9d05ihzb-grpc-1.9.1/bin/grpc_cpp_plugin
shrinking /nix/store/vzyv3j6cln3kkx19ba1h8k7n9d05ihzb-grpc-1.9.1/bin/grpc_verify_jwt
shrinking /nix/store/vzyv3j6cln3kkx19ba1h8k7n9d05ihzb-grpc-1.9.1/bin/grpc_print_google_default_creds_token
shrinking /nix/store/vzyv3j6cln3kkx19ba1h8k7n9d05ihzb-grpc-1.9.1/bin/grpc_create_jwt
shrinking /nix/store/vzyv3j6cln3kkx19ba1h8k7n9d05ihzb-grpc-1.9.1/bin/check_epollexclusive
shrinking /nix/store/vzyv3j6cln3kkx19ba1h8k7n9d05ihzb-grpc-1.9.1/lib/libgrpc_csharp_ext.so
strip is /nix/store/xmpjypwjmp2qi1chs5kr0hacnh161ls4-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/vzyv3j6cln3kkx19ba1h8k7n9d05ihzb-grpc-1.9.1/lib  /nix/store/vzyv3j6cln3kkx19ba1h8k7n9d05ihzb-grpc-1.9.1/bin
patching script interpreter paths in /nix/store/vzyv3j6cln3kkx19ba1h8k7n9d05ihzb-grpc-1.9.1
checking for references to /build in /nix/store/vzyv3j6cln3kkx19ba1h8k7n9d05ihzb-grpc-1.9.1...
```
