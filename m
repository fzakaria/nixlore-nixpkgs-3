From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arpack: 3.5.0 -> 3.6.3
Date: Tue, 25 Sep 2018 14:39:09 +0000
Message-ID: <47325.c424370362@nixpkgs.nixlore.dev>
In-Reply-To: <47325@nixpkgs.nixlore.dev>
References: <47325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47325#issuecomment-424370362
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47325&attempt_id=0f987a3f-b464-4829-8864-573ad80a4fdc)

Attempted: arpack

Partial log (click to expand)
```
make[2]: Leaving directory '/build/arpack-ng-3.6.3/PARPACK'
make[1]: Leaving directory '/build/arpack-ng-3.6.3/PARPACK'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/mr5glsg933qpnds6wca98afpchf8mi0k-arpack-3.6.3
shrinking /nix/store/mr5glsg933qpnds6wca98afpchf8mi0k-arpack-3.6.3/lib/libarpack.so.2.0.0
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/mr5glsg933qpnds6wca98afpchf8mi0k-arpack-3.6.3/lib
patching script interpreter paths in /nix/store/mr5glsg933qpnds6wca98afpchf8mi0k-arpack-3.6.3
checking for references to /build in /nix/store/mr5glsg933qpnds6wca98afpchf8mi0k-arpack-3.6.3...
/nix/store/mr5glsg933qpnds6wca98afpchf8mi0k-arpack-3.6.3
```
