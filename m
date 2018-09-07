From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] capnproto: 0.6.1 -> 0.7.0
Date: Fri, 07 Sep 2018 07:57:37 +0000
Message-ID: <46299.c419356022@nixpkgs.nixlore.dev>
In-Reply-To: <46299@nixpkgs.nixlore.dev>
References: <46299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46299#issuecomment-419356022
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46299&attempt_id=9ae2dbed-3471-4e8d-8a89-5ef029f347aa)

Attempted: capnproto

Partial log (click to expand)
```
shrinking /nix/store/w0b0klrxskc6y347dkbr9zg1w2rxkpk6-capnproto-0.7.0/lib/libcapnp-0.7.0.so
shrinking /nix/store/w0b0klrxskc6y347dkbr9zg1w2rxkpk6-capnproto-0.7.0/lib/libkj-http-0.7.0.so
shrinking /nix/store/w0b0klrxskc6y347dkbr9zg1w2rxkpk6-capnproto-0.7.0/lib/libkj-async-0.7.0.so
shrinking /nix/store/w0b0klrxskc6y347dkbr9zg1w2rxkpk6-capnproto-0.7.0/lib/libkj-test-0.7.0.so
shrinking /nix/store/w0b0klrxskc6y347dkbr9zg1w2rxkpk6-capnproto-0.7.0/lib/libkj-0.7.0.so
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/w0b0klrxskc6y347dkbr9zg1w2rxkpk6-capnproto-0.7.0/lib  /nix/store/w0b0klrxskc6y347dkbr9zg1w2rxkpk6-capnproto-0.7.0/bin
patching script interpreter paths in /nix/store/w0b0klrxskc6y347dkbr9zg1w2rxkpk6-capnproto-0.7.0
checking for references to /build in /nix/store/w0b0klrxskc6y347dkbr9zg1w2rxkpk6-capnproto-0.7.0...
/nix/store/w0b0klrxskc6y347dkbr9zg1w2rxkpk6-capnproto-0.7.0
```
