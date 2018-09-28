From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-symbols: unstable-2017-02-06 -> unstable-2018-05-23
Date: Fri, 28 Sep 2018 18:00:02 +0000
Message-ID: <47468.c425518036@nixpkgs.nixlore.dev>
In-Reply-To: <47468@nixpkgs.nixlore.dev>
References: <47468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47468#issuecomment-425518036
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47468&attempt_id=13b83456-8ca4-41be-914a-8e229f4e2340)

Attempted: go-symbols

Partial log (click to expand)
```
shrinking /nix/store/1rb8rcvdca12ig9fgxj8wn1a2dnz3yvw-go-symbols-unstable-2018-05-23-bin/bin/go-symbols
cannot find section .dynamic
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1rb8rcvdca12ig9fgxj8wn1a2dnz3yvw-go-symbols-unstable-2018-05-23-bin/bin
patching script interpreter paths in /nix/store/1rb8rcvdca12ig9fgxj8wn1a2dnz3yvw-go-symbols-unstable-2018-05-23-bin
head: write error: Broken pipe
checking for references to /build in /nix/store/1rb8rcvdca12ig9fgxj8wn1a2dnz3yvw-go-symbols-unstable-2018-05-23-bin...
cannot find section .dynamic
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
/nix/store/1rb8rcvdca12ig9fgxj8wn1a2dnz3yvw-go-symbols-unstable-2018-05-23-bin
```
