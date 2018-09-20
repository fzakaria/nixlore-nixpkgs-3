From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openal: 1.18.2 -> 1.19.0
Date: Thu, 20 Sep 2018 15:02:37 +0000
Message-ID: <46991.c423217158@nixpkgs.nixlore.dev>
In-Reply-To: <46991@nixpkgs.nixlore.dev>
References: <46991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46991#issuecomment-423217158
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46991&attempt_id=b2389eb7-8024-4ad0-ba23-750a0a7c0e85)

Attempted: openal

Partial log (click to expand)
```
shrinking /nix/store/mykn5iv2q7jlvrk3m66n4gww6xaxl58f-openal-soft-1.19.0/bin/alrecord
shrinking /nix/store/mykn5iv2q7jlvrk3m66n4gww6xaxl58f-openal-soft-1.19.0/bin/altonegen
shrinking /nix/store/mykn5iv2q7jlvrk3m66n4gww6xaxl58f-openal-soft-1.19.0/bin/makehrtf
shrinking /nix/store/mykn5iv2q7jlvrk3m66n4gww6xaxl58f-openal-soft-1.19.0/bin/openal-info
shrinking /nix/store/mykn5iv2q7jlvrk3m66n4gww6xaxl58f-openal-soft-1.19.0/lib/libopenal.so.1.19.0
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/mykn5iv2q7jlvrk3m66n4gww6xaxl58f-openal-soft-1.19.0/lib  /nix/store/mykn5iv2q7jlvrk3m66n4gww6xaxl58f-openal-soft-1.19.0/bin
patching script interpreter paths in /nix/store/mykn5iv2q7jlvrk3m66n4gww6xaxl58f-openal-soft-1.19.0
checking for references to /build in /nix/store/mykn5iv2q7jlvrk3m66n4gww6xaxl58f-openal-soft-1.19.0...
/nix/store/mykn5iv2q7jlvrk3m66n4gww6xaxl58f-openal-soft-1.19.0
```
