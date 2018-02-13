From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grpc: 1.8.3 -> 1.9.1
Date: Tue, 13 Feb 2018 05:20:23 +0000
Message-ID: <34918.c365154187@nixpkgs.nixlore.dev>
In-Reply-To: <34918@nixpkgs.nixlore.dev>
References: <34918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34918#issuecomment-365154187
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34918&attempt_id=eb22a46f-bef5-46ef-bdf1-a9d8211d2476)

Partial log (click to expand)
```
shrinking /nix/store/7blvwps65g820ifw1gnfnhi1lgccpsk2-grpc-1.9.1/bin/gen_hpack_tables
shrinking /nix/store/7blvwps65g820ifw1gnfnhi1lgccpsk2-grpc-1.9.1/bin/grpc_objective_c_plugin
shrinking /nix/store/7blvwps65g820ifw1gnfnhi1lgccpsk2-grpc-1.9.1/bin/grpc_ruby_plugin
shrinking /nix/store/7blvwps65g820ifw1gnfnhi1lgccpsk2-grpc-1.9.1/bin/grpc_node_plugin
shrinking /nix/store/7blvwps65g820ifw1gnfnhi1lgccpsk2-grpc-1.9.1/bin/grpc_php_plugin
shrinking /nix/store/7blvwps65g820ifw1gnfnhi1lgccpsk2-grpc-1.9.1/lib/libgrpc_csharp_ext.so
strip is /nix/store/5qj61lcvzlap87rf6blvf8p577d482bv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/7blvwps65g820ifw1gnfnhi1lgccpsk2-grpc-1.9.1/lib  /nix/store/7blvwps65g820ifw1gnfnhi1lgccpsk2-grpc-1.9.1/bin 
patching script interpreter paths in /nix/store/7blvwps65g820ifw1gnfnhi1lgccpsk2-grpc-1.9.1
checking for references to /tmp/nix-build-grpc-1.9.1.drv-0 in /nix/store/7blvwps65g820ifw1gnfnhi1lgccpsk2-grpc-1.9.1...
```
