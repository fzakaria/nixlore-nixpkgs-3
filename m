From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] numactl: 2.0.11 -> 2.0.12
Date: Wed, 22 Aug 2018 18:11:04 +0000
Message-ID: <45461.c415127037@nixpkgs.nixlore.dev>
In-Reply-To: <45461@nixpkgs.nixlore.dev>
References: <45461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45461#issuecomment-415127037
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45461&attempt_id=5b3e19be-16a5-44bf-84c3-6dd320b587af)

Attempted: numactl

Partial log (click to expand)
```
shrinking /nix/store/xdqy92y24bklxqpvxf5xl6f6k8h065s3-numactl-2.0.12/bin/numademo
shrinking /nix/store/xdqy92y24bklxqpvxf5xl6f6k8h065s3-numactl-2.0.12/bin/numastat
shrinking /nix/store/xdqy92y24bklxqpvxf5xl6f6k8h065s3-numactl-2.0.12/bin/numactl
shrinking /nix/store/xdqy92y24bklxqpvxf5xl6f6k8h065s3-numactl-2.0.12/lib/libnuma.so.1.0.0
gzipping man pages under /nix/store/xdqy92y24bklxqpvxf5xl6f6k8h065s3-numactl-2.0.12/share/man/
/nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip is /nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip
stripping (with command /nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip and flags -S) in /nix/store/xdqy92y24bklxqpvxf5xl6f6k8h065s3-numactl-2.0.12/lib  /nix/store/xdqy92y24bklxqpvxf5xl6f6k8h065s3-numactl-2.0.12/bin
patching script interpreter paths in /nix/store/xdqy92y24bklxqpvxf5xl6f6k8h065s3-numactl-2.0.12
checking for references to /build in /nix/store/xdqy92y24bklxqpvxf5xl6f6k8h065s3-numactl-2.0.12...
/nix/store/xdqy92y24bklxqpvxf5xl6f6k8h065s3-numactl-2.0.12
```
