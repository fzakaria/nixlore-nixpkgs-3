From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yaws: 2.0.5 -> 2.0.6
Date: Tue, 03 Jul 2018 21:31:05 +0000
Message-ID: <42945.c402297824@nixpkgs.nixlore.dev>
In-Reply-To: <42945@nixpkgs.nixlore.dev>
References: <42945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42945#issuecomment-402297824
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42945&attempt_id=0b25350a-3f29-4506-beb1-01eff2c2fe86)

Attempted: yaws

Partial log (click to expand)
```
shrinking /nix/store/vc5va0app2hqsv6521jp8xgqdx2pzpl9-yaws-2.0.6/lib/yaws-2.0.6/priv/lib/yaws_sendfile_drv.so
shrinking /nix/store/vc5va0app2hqsv6521jp8xgqdx2pzpl9-yaws-2.0.6/lib/yaws-2.0.6/priv/lib/setuid_drv.so
shrinking /nix/store/vc5va0app2hqsv6521jp8xgqdx2pzpl9-yaws-2.0.6/lib/yaws-2.0.6/priv/epam
gzipping man pages under /nix/store/vc5va0app2hqsv6521jp8xgqdx2pzpl9-yaws-2.0.6/share/man/
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vc5va0app2hqsv6521jp8xgqdx2pzpl9-yaws-2.0.6/lib  /nix/store/vc5va0app2hqsv6521jp8xgqdx2pzpl9-yaws-2.0.6/bin
patching script interpreter paths in /nix/store/vc5va0app2hqsv6521jp8xgqdx2pzpl9-yaws-2.0.6
/nix/store/vc5va0app2hqsv6521jp8xgqdx2pzpl9-yaws-2.0.6/bin/yaws: interpreter directive changed from "/bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/vc5va0app2hqsv6521jp8xgqdx2pzpl9-yaws-2.0.6...
/nix/store/vc5va0app2hqsv6521jp8xgqdx2pzpl9-yaws-2.0.6
```
