From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arpack: 3.5.0 -> 3.6.3
Date: Tue, 25 Sep 2018 14:36:19 +0000
Message-ID: <47325.c424369073@nixpkgs.nixlore.dev>
In-Reply-To: <47325@nixpkgs.nixlore.dev>
References: <47325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47325#issuecomment-424369073
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47325&attempt_id=7e9cf17c-1f5f-4bff-b276-6b3db0cf01d5)

Attempted: arpack

Partial log (click to expand)
```
make[3]: Leaving directory '/build/arpack-ng-3.6.3/PARPACK'
make[2]: Leaving directory '/build/arpack-ng-3.6.3/PARPACK'
make[1]: Leaving directory '/build/arpack-ng-3.6.3/PARPACK'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/s67zrd0rxszl1pla2bi683m2bdwzk9nj-arpack-3.6.3
shrinking /nix/store/s67zrd0rxszl1pla2bi683m2bdwzk9nj-arpack-3.6.3/lib/libarpack.so.2.0.0
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/s67zrd0rxszl1pla2bi683m2bdwzk9nj-arpack-3.6.3/lib
patching script interpreter paths in /nix/store/s67zrd0rxszl1pla2bi683m2bdwzk9nj-arpack-3.6.3
checking for references to /build in /nix/store/s67zrd0rxszl1pla2bi683m2bdwzk9nj-arpack-3.6.3...
```
