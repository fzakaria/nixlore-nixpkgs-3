From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.redis: 2.10.6 -> 3.0.1
Date: Sun, 18 Nov 2018 14:08:46 +0000
Message-ID: <50589.c439695666@nixpkgs.nixlore.dev>
In-Reply-To: <50589@nixpkgs.nixlore.dev>
References: <50589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50589#issuecomment-439695666
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50589&attempt_id=569e216a-ef17-4229-8f4e-7d2bcd89bd75)

Attempted: python36Packages.redis

Partial log (click to expand)
```
/private/tmp/nix-build-python3.6-redis-3.0.1.drv-0/redis-3.0.1/dist /private/tmp/nix-build-python3.6-redis-3.0.1.drv-0/redis-3.0.1
Processing ./redis-3.0.1-py2.py3-none-any.whl
Installing collected packages: redis
Successfully installed redis-3.0.1
/private/tmp/nix-build-python3.6-redis-3.0.1.drv-0/redis-3.0.1
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/rhg79am1xv6zxclmdpz3zvzdj2iqwphr-python3.6-redis-3.0.1/lib
patching script interpreter paths in /nix/store/rhg79am1xv6zxclmdpz3zvzdj2iqwphr-python3.6-redis-3.0.1
/nix/store/rhg79am1xv6zxclmdpz3zvzdj2iqwphr-python3.6-redis-3.0.1
```
