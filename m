From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update Bitcoin and its MiniUPnPc dependency
Date: Mon, 30 Jul 2018 03:41:56 +0000
Message-ID: <44214.c408738165@nixpkgs.nixlore.dev>
In-Reply-To: <44214@nixpkgs.nixlore.dev>
References: <44214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44214#issuecomment-408738165
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44214&attempt_id=de0c094d-2a58-47f8-8ee4-3530e7b18159)

Attempted: bitcoin, miniupnpc_2

Partial log (click to expand)
```
shrinking /nix/store/8xmyqlfb9c90nd6xk9yb8zmh87vwspci-bitcoin-0.16.2/bin/bitcoind
shrinking /nix/store/8xmyqlfb9c90nd6xk9yb8zmh87vwspci-bitcoin-0.16.2/bin/bitcoin-tx
gzipping man pages under /nix/store/8xmyqlfb9c90nd6xk9yb8zmh87vwspci-bitcoin-0.16.2/share/man/
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8xmyqlfb9c90nd6xk9yb8zmh87vwspci-bitcoin-0.16.2/lib  /nix/store/8xmyqlfb9c90nd6xk9yb8zmh87vwspci-bitcoin-0.16.2/bin
patching script interpreter paths in /nix/store/8xmyqlfb9c90nd6xk9yb8zmh87vwspci-bitcoin-0.16.2
checking for references to /build in /nix/store/8xmyqlfb9c90nd6xk9yb8zmh87vwspci-bitcoin-0.16.2...
postPatchMkspecs
/nix/store/8xmyqlfb9c90nd6xk9yb8zmh87vwspci-bitcoin-0.16.2
/nix/store/5zx8dghhhg3yy0i25wjc8dzji6c1s8dj-miniupnpc-2.0.20180203
```
