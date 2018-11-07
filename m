From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grpcurl: init at 1.0.0
Date: Wed, 07 Nov 2018 13:47:54 +0000
Message-ID: <49837.c436627997@nixpkgs.nixlore.dev>
In-Reply-To: <49837@nixpkgs.nixlore.dev>
References: <49837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49837#issuecomment-436627997
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49837&attempt_id=e1ef823f-2e72-40a6-a3da-52cb8622356c)

Attempted: grpcurl

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/lfkzd5mlvq3v2c3z9xp11qx5lbgnfbqd-grpcurl-1.0.0-bin
shrinking /nix/store/lfkzd5mlvq3v2c3z9xp11qx5lbgnfbqd-grpcurl-1.0.0-bin/bin/bankdemo
shrinking /nix/store/lfkzd5mlvq3v2c3z9xp11qx5lbgnfbqd-grpcurl-1.0.0-bin/bin/grpcurl
shrinking /nix/store/lfkzd5mlvq3v2c3z9xp11qx5lbgnfbqd-grpcurl-1.0.0-bin/bin/testserver
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/lfkzd5mlvq3v2c3z9xp11qx5lbgnfbqd-grpcurl-1.0.0-bin/bin
patching script interpreter paths in /nix/store/lfkzd5mlvq3v2c3z9xp11qx5lbgnfbqd-grpcurl-1.0.0-bin
checking for references to /build in /nix/store/lfkzd5mlvq3v2c3z9xp11qx5lbgnfbqd-grpcurl-1.0.0-bin...
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
/nix/store/lfkzd5mlvq3v2c3z9xp11qx5lbgnfbqd-grpcurl-1.0.0-bin
```
