From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uclibc: 1.0.30 -> 1.0.31
Date: Sun, 18 Nov 2018 07:28:05 +0000
Message-ID: <50549.c439673402@nixpkgs.nixlore.dev>
In-Reply-To: <50549@nixpkgs.nixlore.dev>
References: <50549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50549#issuecomment-439673402
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50549&attempt_id=29463068-bed1-4ddc-b39f-537f41477253)

Attempted: uclibc

Partial log (click to expand)
```
shrinking /nix/store/021k6f846ih7pig1rq7vs20yg69wr6f1-uclibc-ng-1.0.31/lib/libuClibc-1.0.31.so
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/021k6f846ih7pig1rq7vs20yg69wr6f1-uclibc-ng-1.0.31/lib
patching script interpreter paths in /nix/store/021k6f846ih7pig1rq7vs20yg69wr6f1-uclibc-ng-1.0.31
checking for references to /build in /nix/store/021k6f846ih7pig1rq7vs20yg69wr6f1-uclibc-ng-1.0.31...
wrong ELF type
wrong ELF type
wrong ELF type
wrong ELF type
/nix/store/021k6f846ih7pig1rq7vs20yg69wr6f1-uclibc-ng-1.0.31
```
