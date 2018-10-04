From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bzflag: 2.4.14 -> 2.4.16
Date: Thu, 04 Oct 2018 06:32:57 +0000
Message-ID: <47852.c426901009@nixpkgs.nixlore.dev>
In-Reply-To: <47852@nixpkgs.nixlore.dev>
References: <47852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47852#issuecomment-426901009
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47852&attempt_id=31ed10cb-c797-4313-8f67-1ba92836c533)

Attempted: bzflag

Partial log (click to expand)
```
shrinking /nix/store/rgxzm1vbkhy324hcjjw5gid2gysa126w-bzflag-2.4.16/lib/bzflag/customPollTypeSample.so
shrinking /nix/store/rgxzm1vbkhy324hcjjw5gid2gysa126w-bzflag-2.4.16/lib/bzflag/flagStay.so
shrinking /nix/store/rgxzm1vbkhy324hcjjw5gid2gysa126w-bzflag-2.4.16/lib/bzflag/serverControl.so
shrinking /nix/store/rgxzm1vbkhy324hcjjw5gid2gysa126w-bzflag-2.4.16/lib/bzflag/RogueGenocide.so
gzipping man pages under /nix/store/rgxzm1vbkhy324hcjjw5gid2gysa126w-bzflag-2.4.16/share/man/
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rgxzm1vbkhy324hcjjw5gid2gysa126w-bzflag-2.4.16/lib  /nix/store/rgxzm1vbkhy324hcjjw5gid2gysa126w-bzflag-2.4.16/bin
patching script interpreter paths in /nix/store/rgxzm1vbkhy324hcjjw5gid2gysa126w-bzflag-2.4.16
checking for references to /build in /nix/store/rgxzm1vbkhy324hcjjw5gid2gysa126w-bzflag-2.4.16...
/nix/store/rgxzm1vbkhy324hcjjw5gid2gysa126w-bzflag-2.4.16
```
