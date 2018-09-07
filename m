From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miniupnpc_2: 2.0.20180203 -> 2.1
Date: Fri, 07 Sep 2018 00:56:24 +0000
Message-ID: <46250.c419286909@nixpkgs.nixlore.dev>
In-Reply-To: <46250@nixpkgs.nixlore.dev>
References: <46250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46250#issuecomment-419286909
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46250&attempt_id=144e1dce-fdee-4a8c-ac04-4d75bc5422b4)

Attempted: miniupnpc_2

Partial log (click to expand)
```
install -m 755 external-ip.sh /nix/store/008hb70bkiv8686pra4krypg0cq6h7x4-miniupnpc-2.1/bin/external-ip
install -d /nix/store/008hb70bkiv8686pra4krypg0cq6h7x4-miniupnpc-2.1/share/man/man3
install -m 644 man3/miniupnpc.3 /nix/store/008hb70bkiv8686pra4krypg0cq6h7x4-miniupnpc-2.1/share/man/man3/miniupnpc.3
post-installation fixup
gzipping man pages under /nix/store/008hb70bkiv8686pra4krypg0cq6h7x4-miniupnpc-2.1/share/man/
strip is /nix/store/a10rrqfq8yz3sdv5vlzvss0b3z8l9vs9-cctools-port-895/bin/strip
stripping (with command strip and flags -S) in /nix/store/008hb70bkiv8686pra4krypg0cq6h7x4-miniupnpc-2.1/lib  /nix/store/008hb70bkiv8686pra4krypg0cq6h7x4-miniupnpc-2.1/bin
patching script interpreter paths in /nix/store/008hb70bkiv8686pra4krypg0cq6h7x4-miniupnpc-2.1
/nix/store/008hb70bkiv8686pra4krypg0cq6h7x4-miniupnpc-2.1/bin/external-ip: interpreter directive changed from "/bin/sh" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/sh"
/nix/store/008hb70bkiv8686pra4krypg0cq6h7x4-miniupnpc-2.1
```
