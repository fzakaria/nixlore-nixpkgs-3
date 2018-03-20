From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnustep.base: 1.24.9 -> 1.25.1
Date: Tue, 20 Mar 2018 10:09:03 +0000
Message-ID: <37428.c374542093@nixpkgs.nixlore.dev>
In-Reply-To: <37428@nixpkgs.nixlore.dev>
References: <37428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37428#issuecomment-374542093
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37428&attempt_id=4ca4c171-4d00-4ad6-9ac3-dfd71914377c)

Attempted: gnustep.base

Partial log (click to expand)
```
shrinking /nix/store/d1r6dw96xk6y9svv1f5wnkiba88j0zgl-gnustep-base-1.25.1/bin/.pl-wrapped
shrinking /nix/store/d1r6dw96xk6y9svv1f5wnkiba88j0zgl-gnustep-base-1.25.1/bin/.defaults-wrapped
shrinking /nix/store/d1r6dw96xk6y9svv1f5wnkiba88j0zgl-gnustep-base-1.25.1/bin/.autogsdoc-wrapped
shrinking /nix/store/d1r6dw96xk6y9svv1f5wnkiba88j0zgl-gnustep-base-1.25.1/lib/libgnustep-base.so.1.25.1
gzipping man pages under /nix/store/d1r6dw96xk6y9svv1f5wnkiba88j0zgl-gnustep-base-1.25.1/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/d1r6dw96xk6y9svv1f5wnkiba88j0zgl-gnustep-base-1.25.1/lib  /nix/store/d1r6dw96xk6y9svv1f5wnkiba88j0zgl-gnustep-base-1.25.1/bin
patching script interpreter paths in /nix/store/d1r6dw96xk6y9svv1f5wnkiba88j0zgl-gnustep-base-1.25.1
checking for references to /tmp/nix-build-gnustep-base-1.25.1.drv-0 in /nix/store/d1r6dw96xk6y9svv1f5wnkiba88j0zgl-gnustep-base-1.25.1...
/nix/store/d1r6dw96xk6y9svv1f5wnkiba88j0zgl-gnustep-base-1.25.1
```
