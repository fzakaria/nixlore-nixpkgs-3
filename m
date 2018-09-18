From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] czmq: 4.0.2 -> 4.1.1
Date: Tue, 18 Sep 2018 19:58:04 +0000
Message-ID: <46855.c422530033@nixpkgs.nixlore.dev>
In-Reply-To: <46855@nixpkgs.nixlore.dev>
References: <46855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46855#issuecomment-422530033
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46855&attempt_id=f7ed39ff-2b47-4c1e-994f-f384d5aab0c1)

Attempted: czmq

Partial log (click to expand)
```
make[1]: Leaving directory '/build/czmq-4.1.1'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/4si4wbcdvjhn6z10fwfzg73ppqvl74fn-czmq-4.1.1
shrinking /nix/store/4si4wbcdvjhn6z10fwfzg73ppqvl74fn-czmq-4.1.1/bin/zmakecert
shrinking /nix/store/4si4wbcdvjhn6z10fwfzg73ppqvl74fn-czmq-4.1.1/lib/libczmq.so.4.1.1
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4si4wbcdvjhn6z10fwfzg73ppqvl74fn-czmq-4.1.1/lib  /nix/store/4si4wbcdvjhn6z10fwfzg73ppqvl74fn-czmq-4.1.1/bin
patching script interpreter paths in /nix/store/4si4wbcdvjhn6z10fwfzg73ppqvl74fn-czmq-4.1.1
checking for references to /build in /nix/store/4si4wbcdvjhn6z10fwfzg73ppqvl74fn-czmq-4.1.1...
/nix/store/4si4wbcdvjhn6z10fwfzg73ppqvl74fn-czmq-4.1.1
```
