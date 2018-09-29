From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ejson: init at 1.2.0
Date: Sat, 29 Sep 2018 18:15:21 +0000
Message-ID: <47389.c425665162@nixpkgs.nixlore.dev>
In-Reply-To: <47389@nixpkgs.nixlore.dev>
References: <47389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47389#issuecomment-425665162
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47389&attempt_id=60829340-4982-400f-b009-34c09c2e0de8)

Attempted: ejson

Partial log (click to expand)
```
shrinking /nix/store/k5cym539n3qwzb7dfzsnl4r01hxrhp7r-ejson-1.2.0-bin/bin/ejson
cannot find section .dynamic
gzipping man pages under /nix/store/k5cym539n3qwzb7dfzsnl4r01hxrhp7r-ejson-1.2.0-bin/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/k5cym539n3qwzb7dfzsnl4r01hxrhp7r-ejson-1.2.0-bin/bin
patching script interpreter paths in /nix/store/k5cym539n3qwzb7dfzsnl4r01hxrhp7r-ejson-1.2.0-bin
checking for references to /build in /nix/store/k5cym539n3qwzb7dfzsnl4r01hxrhp7r-ejson-1.2.0-bin...
cannot find section .dynamic
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
/nix/store/k5cym539n3qwzb7dfzsnl4r01hxrhp7r-ejson-1.2.0-bin
```
