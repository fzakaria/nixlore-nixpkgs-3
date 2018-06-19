From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redis: 4.0.9 -> 4.0.10
Date: Tue, 19 Jun 2018 06:35:58 +0000
Message-ID: <42210.c398290171@nixpkgs.nixlore.dev>
In-Reply-To: <42210@nixpkgs.nixlore.dev>
References: <42210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42210#issuecomment-398290171
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42210&attempt_id=bdc04a01-67a8-4342-a15d-d51669502b64)

Attempted: redis

Partial log (click to expand)
```
    INSTALL install
    INSTALL install
    INSTALL install
    INSTALL install
make[1]: Leaving directory '/private/tmp/nix-build-redis-4.0.10.drv-0/redis-4.0.10/src'
post-installation fixup
strip is /nix/store/8q05v40n0f7amgw70pk6bkb23r7hrzgn-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/wshkbg8pb757d40fpman9g2fqjfbrhmw-redis-4.0.10/bin
patching script interpreter paths in /nix/store/wshkbg8pb757d40fpman9g2fqjfbrhmw-redis-4.0.10
/nix/store/wshkbg8pb757d40fpman9g2fqjfbrhmw-redis-4.0.10
```
