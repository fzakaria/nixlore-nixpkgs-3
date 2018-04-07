From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iproute: 4.15.0 -> 4.16.0
Date: Sat, 07 Apr 2018 20:36:10 +0000
Message-ID: <38556.c379497437@nixpkgs.nixlore.dev>
In-Reply-To: <38556@nixpkgs.nixlore.dev>
References: <38556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38556#issuecomment-379497437
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38556&attempt_id=e3c2edd4-81de-4498-ba7a-73c2609907f5)

Attempted: iproute

Partial log (click to expand)
```
shrinking /nix/store/wk7fql3ag8aq1n2zy5v7r25h2cjnfqr0-iproute2-4.16.0/sbin/tc
shrinking /nix/store/wk7fql3ag8aq1n2zy5v7r25h2cjnfqr0-iproute2-4.16.0/sbin/rtmon
shrinking /nix/store/wk7fql3ag8aq1n2zy5v7r25h2cjnfqr0-iproute2-4.16.0/sbin/ip
gzipping man pages under /nix/store/wk7fql3ag8aq1n2zy5v7r25h2cjnfqr0-iproute2-4.16.0/share/man/
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wk7fql3ag8aq1n2zy5v7r25h2cjnfqr0-iproute2-4.16.0/lib  /nix/store/wk7fql3ag8aq1n2zy5v7r25h2cjnfqr0-iproute2-4.16.0/sbin
patching script interpreter paths in /nix/store/wk7fql3ag8aq1n2zy5v7r25h2cjnfqr0-iproute2-4.16.0
checking for references to /build in /nix/store/wk7fql3ag8aq1n2zy5v7r25h2cjnfqr0-iproute2-4.16.0...
moving /nix/store/wk7fql3ag8aq1n2zy5v7r25h2cjnfqr0-iproute2-4.16.0/sbin/* to /nix/store/wk7fql3ag8aq1n2zy5v7r25h2cjnfqr0-iproute2-4.16.0/bin
/nix/store/wk7fql3ag8aq1n2zy5v7r25h2cjnfqr0-iproute2-4.16.0
```
