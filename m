From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kid3: 3.6.1 -> 3.6.2
Date: Thu, 30 Aug 2018 23:05:17 +0000
Message-ID: <45826.c417495546@nixpkgs.nixlore.dev>
In-Reply-To: <45826@nixpkgs.nixlore.dev>
References: <45826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45826#issuecomment-417495546
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45826&attempt_id=6628a362-c260-4d5d-ae5c-8f9f07985f81)

Attempted: kid3

Partial log (click to expand)
```
shrinking /nix/store/9snbf2hqp4sqfsnnnfgggkm2k72jxwd1-kid3-3.6.2/lib/kid3/plugins/libfreedbimport.so
shrinking /nix/store/9snbf2hqp4sqfsnnnfgggkm2k72jxwd1-kid3-3.6.2/lib/kid3/plugins/libdiscogsimport.so
shrinking /nix/store/9snbf2hqp4sqfsnnnfgggkm2k72jxwd1-kid3-3.6.2/lib/kid3/plugins/libamazonimport.so
gzipping man pages under /nix/store/9snbf2hqp4sqfsnnnfgggkm2k72jxwd1-kid3-3.6.2/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9snbf2hqp4sqfsnnnfgggkm2k72jxwd1-kid3-3.6.2/lib  /nix/store/9snbf2hqp4sqfsnnnfgggkm2k72jxwd1-kid3-3.6.2/bin
patching script interpreter paths in /nix/store/9snbf2hqp4sqfsnnnfgggkm2k72jxwd1-kid3-3.6.2
checking for references to /build in /nix/store/9snbf2hqp4sqfsnnnfgggkm2k72jxwd1-kid3-3.6.2...
postPatchMkspecs
/nix/store/9snbf2hqp4sqfsnnnfgggkm2k72jxwd1-kid3-3.6.2
```
