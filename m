From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcouchbase: 2.8.4 -> 2.8.5
Date: Wed, 14 Mar 2018 22:27:33 +0000
Message-ID: <37032.c373195984@nixpkgs.nixlore.dev>
In-Reply-To: <37032@nixpkgs.nixlore.dev>
References: <37032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37032#issuecomment-373195984
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37032&attempt_id=2815d9bb-f77d-4d0c-bc61-c7f186fad880)

Attempted: libcouchbase

Partial log (click to expand)
```
shrinking /nix/store/hl81vpsfg8v265spqy58yy25hccl66i2-libcouchbase-2.8.5/bin/cbc
shrinking /nix/store/hl81vpsfg8v265spqy58yy25hccl66i2-libcouchbase-2.8.5/bin/cbc-n1qlback
shrinking /nix/store/hl81vpsfg8v265spqy58yy25hccl66i2-libcouchbase-2.8.5/bin/cbc-pillowfight
shrinking /nix/store/hl81vpsfg8v265spqy58yy25hccl66i2-libcouchbase-2.8.5/lib/libcouchbase_libevent.so
shrinking /nix/store/hl81vpsfg8v265spqy58yy25hccl66i2-libcouchbase-2.8.5/lib/libcouchbase.so.2.0.53
gzipping man pages under /nix/store/hl81vpsfg8v265spqy58yy25hccl66i2-libcouchbase-2.8.5/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/hl81vpsfg8v265spqy58yy25hccl66i2-libcouchbase-2.8.5/lib  /nix/store/hl81vpsfg8v265spqy58yy25hccl66i2-libcouchbase-2.8.5/bin 
patching script interpreter paths in /nix/store/hl81vpsfg8v265spqy58yy25hccl66i2-libcouchbase-2.8.5
checking for references to /tmp/nix-build-libcouchbase-2.8.5.drv-0 in /nix/store/hl81vpsfg8v265spqy58yy25hccl66i2-libcouchbase-2.8.5...
```
