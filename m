From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geis: fix build
Date: Fri, 14 Sep 2018 17:59:43 +0000
Message-ID: <46663.c421437705@nixpkgs.nixlore.dev>
In-Reply-To: <46663@nixpkgs.nixlore.dev>
References: <46663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46663#issuecomment-421437705
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46663&attempt_id=5ee8c1ec-b231-4518-b8ea-ee4653aaa52d)

Attempted: geis

Partial log (click to expand)
```
shrinking /nix/store/3k6m8d2xqx300pph361l31mrkyl3cm67-geis-2.2.17/lib/python3.6/site-packages/_geis_bindings.so
shrinking /nix/store/3k6m8d2xqx300pph361l31mrkyl3cm67-geis-2.2.17/lib/libgeis.so.1.3.0
gzipping man pages under /nix/store/3k6m8d2xqx300pph361l31mrkyl3cm67-geis-2.2.17/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3k6m8d2xqx300pph361l31mrkyl3cm67-geis-2.2.17/lib  /nix/store/3k6m8d2xqx300pph361l31mrkyl3cm67-geis-2.2.17/bin
patching script interpreter paths in /nix/store/3k6m8d2xqx300pph361l31mrkyl3cm67-geis-2.2.17
/nix/store/3k6m8d2xqx300pph361l31mrkyl3cm67-geis-2.2.17/bin/.pygeis-wrapped: interpreter directive changed from "/usr/bin/python3" to "/nix/store/sb88r9crdhinhkm6vpxwzf5zmij86p8v-python3-3.6.6/bin/python3"
/nix/store/3k6m8d2xqx300pph361l31mrkyl3cm67-geis-2.2.17/bin/.geisview-wrapped: interpreter directive changed from "/usr/bin/python3" to "/nix/store/sb88r9crdhinhkm6vpxwzf5zmij86p8v-python3-3.6.6/bin/python3"
checking for references to /build in /nix/store/3k6m8d2xqx300pph361l31mrkyl3cm67-geis-2.2.17...
/nix/store/3k6m8d2xqx300pph361l31mrkyl3cm67-geis-2.2.17
```
