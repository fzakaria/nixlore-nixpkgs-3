From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grpcurl: init at 1.0.0
Date: Wed, 07 Nov 2018 13:47:32 +0000
Message-ID: <49837.c436627892@nixpkgs.nixlore.dev>
In-Reply-To: <49837@nixpkgs.nixlore.dev>
References: <49837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49837#issuecomment-436627892
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49837&attempt_id=759206d8-ca51-4ed4-8417-a4d641f24da2)

Attempted: grpcurl

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/lr9fi3i9029dj500mrz96k80qy6bcs18-grpcurl-1.0.0-bin
shrinking /nix/store/lr9fi3i9029dj500mrz96k80qy6bcs18-grpcurl-1.0.0-bin/bin/bankdemo
shrinking /nix/store/lr9fi3i9029dj500mrz96k80qy6bcs18-grpcurl-1.0.0-bin/bin/testserver
shrinking /nix/store/lr9fi3i9029dj500mrz96k80qy6bcs18-grpcurl-1.0.0-bin/bin/grpcurl
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/lr9fi3i9029dj500mrz96k80qy6bcs18-grpcurl-1.0.0-bin/bin
patching script interpreter paths in /nix/store/lr9fi3i9029dj500mrz96k80qy6bcs18-grpcurl-1.0.0-bin
checking for references to /build in /nix/store/lr9fi3i9029dj500mrz96k80qy6bcs18-grpcurl-1.0.0-bin...
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
/nix/store/lr9fi3i9029dj500mrz96k80qy6bcs18-grpcurl-1.0.0-bin
```
