From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ejson: init at 1.2.0
Date: Sat, 29 Sep 2018 18:16:26 +0000
Message-ID: <47389.c425665269@nixpkgs.nixlore.dev>
In-Reply-To: <47389@nixpkgs.nixlore.dev>
References: <47389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47389#issuecomment-425665269
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47389&attempt_id=e81ce89c-3137-4845-8ce5-7e5c1b5eeb5c)

Attempted: ejson

Partial log (click to expand)
```
shrinking /nix/store/dg44i5bgrqxjyfbg6xn7mkq7s912i7lk-ejson-1.2.0-bin/bin/ejson
cannot find section .dynamic
gzipping man pages under /nix/store/dg44i5bgrqxjyfbg6xn7mkq7s912i7lk-ejson-1.2.0-bin/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/dg44i5bgrqxjyfbg6xn7mkq7s912i7lk-ejson-1.2.0-bin/bin
patching script interpreter paths in /nix/store/dg44i5bgrqxjyfbg6xn7mkq7s912i7lk-ejson-1.2.0-bin
checking for references to /build in /nix/store/dg44i5bgrqxjyfbg6xn7mkq7s912i7lk-ejson-1.2.0-bin...
cannot find section .dynamic
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
/nix/store/dg44i5bgrqxjyfbg6xn7mkq7s912i7lk-ejson-1.2.0-bin
```
