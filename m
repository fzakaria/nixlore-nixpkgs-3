From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grpc: 1.9.1 -> 1.10.0
Date: Fri, 09 Mar 2018 00:16:34 +0000
Message-ID: <36585.c371670180@nixpkgs.nixlore.dev>
In-Reply-To: <36585@nixpkgs.nixlore.dev>
References: <36585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36585#issuecomment-371670180
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36585&attempt_id=c059bf47-3e81-4bea-9f85-325bf5e97c44)

Partial log (click to expand)
```
shrinking /nix/store/s029z4799i5rdc6mmnqim25mc61zb4x2-grpc-1.10.0/bin/grpc_cpp_plugin
shrinking /nix/store/s029z4799i5rdc6mmnqim25mc61zb4x2-grpc-1.10.0/bin/grpc_verify_jwt
shrinking /nix/store/s029z4799i5rdc6mmnqim25mc61zb4x2-grpc-1.10.0/bin/grpc_print_google_default_creds_token
shrinking /nix/store/s029z4799i5rdc6mmnqim25mc61zb4x2-grpc-1.10.0/bin/grpc_create_jwt
shrinking /nix/store/s029z4799i5rdc6mmnqim25mc61zb4x2-grpc-1.10.0/bin/check_epollexclusive
shrinking /nix/store/s029z4799i5rdc6mmnqim25mc61zb4x2-grpc-1.10.0/lib/libgrpc_csharp_ext.so
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/s029z4799i5rdc6mmnqim25mc61zb4x2-grpc-1.10.0/lib  /nix/store/s029z4799i5rdc6mmnqim25mc61zb4x2-grpc-1.10.0/bin
patching script interpreter paths in /nix/store/s029z4799i5rdc6mmnqim25mc61zb4x2-grpc-1.10.0
checking for references to /build in /nix/store/s029z4799i5rdc6mmnqim25mc61zb4x2-grpc-1.10.0...
```
