From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xercesc: 3.2.1 -> 3.2.2
Date: Thu, 20 Sep 2018 07:23:06 +0000
Message-ID: <46936.c423069840@nixpkgs.nixlore.dev>
In-Reply-To: <46936@nixpkgs.nixlore.dev>
References: <46936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46936#issuecomment-423069840
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46936&attempt_id=160347c4-b360-4cfe-8c52-78e0101cb99f)

Attempted: xercesc

Partial log (click to expand)
```
shrinking /nix/store/ypvd654yd1bzivcighdrhkrd93aw51wf-xerces-c-3.2.2/bin/EnumVal
shrinking /nix/store/ypvd654yd1bzivcighdrhkrd93aw51wf-xerces-c-3.2.2/bin/DOMPrint
shrinking /nix/store/ypvd654yd1bzivcighdrhkrd93aw51wf-xerces-c-3.2.2/bin/DOMCount
shrinking /nix/store/ypvd654yd1bzivcighdrhkrd93aw51wf-xerces-c-3.2.2/bin/CreateDOMDocument
shrinking /nix/store/ypvd654yd1bzivcighdrhkrd93aw51wf-xerces-c-3.2.2/lib/libxerces-c-3.2.so
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ypvd654yd1bzivcighdrhkrd93aw51wf-xerces-c-3.2.2/lib  /nix/store/ypvd654yd1bzivcighdrhkrd93aw51wf-xerces-c-3.2.2/bin
patching script interpreter paths in /nix/store/ypvd654yd1bzivcighdrhkrd93aw51wf-xerces-c-3.2.2
checking for references to /build in /nix/store/ypvd654yd1bzivcighdrhkrd93aw51wf-xerces-c-3.2.2...
/nix/store/ypvd654yd1bzivcighdrhkrd93aw51wf-xerces-c-3.2.2
```
