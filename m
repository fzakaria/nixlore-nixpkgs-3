From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elfutils: 0.173 -> 0.174
Date: Fri, 21 Sep 2018 00:07:33 +0000
Message-ID: <47081.c423373141@nixpkgs.nixlore.dev>
In-Reply-To: <47081@nixpkgs.nixlore.dev>
References: <47081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47081#issuecomment-423373141
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47081&attempt_id=57f38f48-f4ed-4b4d-b89d-506fdc1b1060)

Attempted: elfutils

Partial log (click to expand)
```
shrinking /nix/store/cql67ghipsrxqbahi114zf7f7lagpxcm-elfutils-0.174/lib/elfutils/libebl_i386-0.174.so
shrinking /nix/store/cql67ghipsrxqbahi114zf7f7lagpxcm-elfutils-0.174/lib/libasm-0.174.so
shrinking /nix/store/cql67ghipsrxqbahi114zf7f7lagpxcm-elfutils-0.174/lib/libdw-0.174.so
shrinking /nix/store/cql67ghipsrxqbahi114zf7f7lagpxcm-elfutils-0.174/lib/libelf-0.174.so
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/cql67ghipsrxqbahi114zf7f7lagpxcm-elfutils-0.174/lib  /nix/store/cql67ghipsrxqbahi114zf7f7lagpxcm-elfutils-0.174/bin
patching script interpreter paths in /nix/store/cql67ghipsrxqbahi114zf7f7lagpxcm-elfutils-0.174
/nix/store/cql67ghipsrxqbahi114zf7f7lagpxcm-elfutils-0.174/bin/eu-make-debug-archive: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/cql67ghipsrxqbahi114zf7f7lagpxcm-elfutils-0.174...
/nix/store/cql67ghipsrxqbahi114zf7f7lagpxcm-elfutils-0.174
```
