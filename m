From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clib: 1.8.0 -> 1.8.1
Date: Fri, 07 Sep 2018 06:54:00 +0000
Message-ID: <46292.c419341582@nixpkgs.nixlore.dev>
In-Reply-To: <46292@nixpkgs.nixlore.dev>
References: <46292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46292#issuecomment-419341582
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46292&attempt_id=1c7bfc7c-ed37-4ddc-8181-f4bd3741fb87)

Attempted: clib

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/nidnn74i3wx25c95zzw14w333xjm0a9a-clib-1.8.1
shrinking /nix/store/nidnn74i3wx25c95zzw14w333xjm0a9a-clib-1.8.1/bin/clib-search
shrinking /nix/store/nidnn74i3wx25c95zzw14w333xjm0a9a-clib-1.8.1/bin/clib-install
shrinking /nix/store/nidnn74i3wx25c95zzw14w333xjm0a9a-clib-1.8.1/bin/clib
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/nidnn74i3wx25c95zzw14w333xjm0a9a-clib-1.8.1/bin
patching script interpreter paths in /nix/store/nidnn74i3wx25c95zzw14w333xjm0a9a-clib-1.8.1
checking for references to /build in /nix/store/nidnn74i3wx25c95zzw14w333xjm0a9a-clib-1.8.1...
/nix/store/nidnn74i3wx25c95zzw14w333xjm0a9a-clib-1.8.1
```
