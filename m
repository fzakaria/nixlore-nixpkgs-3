From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] afflib: 3.7.16 -> 3.7.17
Date: Fri, 21 Sep 2018 01:12:33 +0000
Message-ID: <47090.c423382391@nixpkgs.nixlore.dev>
In-Reply-To: <47090@nixpkgs.nixlore.dev>
References: <47090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47090#issuecomment-423382391
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47090&attempt_id=842c3d5a-a39d-4c8e-b762-022a34613c0e)

Attempted: afflib

Partial log (click to expand)
```
shrinking /nix/store/4xvbg5gcj4db5paibldfqqbwyaqhjs0w-afflib-3.7.17/bin/affconvert
shrinking /nix/store/4xvbg5gcj4db5paibldfqqbwyaqhjs0w-afflib-3.7.17/bin/affcompare
shrinking /nix/store/4xvbg5gcj4db5paibldfqqbwyaqhjs0w-afflib-3.7.17/bin/affcat
shrinking /nix/store/4xvbg5gcj4db5paibldfqqbwyaqhjs0w-afflib-3.7.17/lib/libafflib.so.0.0.0
gzipping man pages under /nix/store/4xvbg5gcj4db5paibldfqqbwyaqhjs0w-afflib-3.7.17/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4xvbg5gcj4db5paibldfqqbwyaqhjs0w-afflib-3.7.17/lib  /nix/store/4xvbg5gcj4db5paibldfqqbwyaqhjs0w-afflib-3.7.17/bin
patching script interpreter paths in /nix/store/4xvbg5gcj4db5paibldfqqbwyaqhjs0w-afflib-3.7.17
checking for references to /build in /nix/store/4xvbg5gcj4db5paibldfqqbwyaqhjs0w-afflib-3.7.17...
/nix/store/4xvbg5gcj4db5paibldfqqbwyaqhjs0w-afflib-3.7.17
```
