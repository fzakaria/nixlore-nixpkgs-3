From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xercesc: 3.1.4 -> 3.2.1
Date: Wed, 21 Mar 2018 13:43:42 +0000
Message-ID: <37564.c374940755@nixpkgs.nixlore.dev>
In-Reply-To: <37564@nixpkgs.nixlore.dev>
References: <37564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37564#issuecomment-374940755
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37564&attempt_id=91549ec4-2754-4e85-875e-2f464de0a6f1)

Attempted: xercesc

Partial log (click to expand)
```
shrinking /nix/store/g6x59nz9ixvwwvq63sc6bvkrn3nld0mq-xerces-c-3.2.1/bin/EnumVal
shrinking /nix/store/g6x59nz9ixvwwvq63sc6bvkrn3nld0mq-xerces-c-3.2.1/bin/DOMPrint
shrinking /nix/store/g6x59nz9ixvwwvq63sc6bvkrn3nld0mq-xerces-c-3.2.1/bin/DOMCount
shrinking /nix/store/g6x59nz9ixvwwvq63sc6bvkrn3nld0mq-xerces-c-3.2.1/bin/CreateDOMDocument
shrinking /nix/store/g6x59nz9ixvwwvq63sc6bvkrn3nld0mq-xerces-c-3.2.1/lib/libxerces-c-3.2.so
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/g6x59nz9ixvwwvq63sc6bvkrn3nld0mq-xerces-c-3.2.1/lib  /nix/store/g6x59nz9ixvwwvq63sc6bvkrn3nld0mq-xerces-c-3.2.1/bin
patching script interpreter paths in /nix/store/g6x59nz9ixvwwvq63sc6bvkrn3nld0mq-xerces-c-3.2.1
checking for references to /build in /nix/store/g6x59nz9ixvwwvq63sc6bvkrn3nld0mq-xerces-c-3.2.1...
/nix/store/g6x59nz9ixvwwvq63sc6bvkrn3nld0mq-xerces-c-3.2.1
```
