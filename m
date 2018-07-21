From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poppler_utils: 0.66.0 -> 0.67.0
Date: Sat, 21 Jul 2018 19:54:35 +0000
Message-ID: <43915.c406819904@nixpkgs.nixlore.dev>
In-Reply-To: <43915@nixpkgs.nixlore.dev>
References: <43915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43915#issuecomment-406819904
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43915&attempt_id=0fc99cb3-98c9-4b99-b2dc-1f336b5120fb)

Attempted: poppler_utils

Partial log (click to expand)
```
strip is /nix/store/7iyn7gn33i7xxjgmwf25k20246y6nd9d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xwlf6fr32sjbgdyv16gl8bmjsqh8xlf6-poppler-utils-0.67.0/lib  /nix/store/xwlf6fr32sjbgdyv16gl8bmjsqh8xlf6-poppler-utils-0.67.0/bin
patching script interpreter paths in /nix/store/xwlf6fr32sjbgdyv16gl8bmjsqh8xlf6-poppler-utils-0.67.0
checking for references to /build in /nix/store/xwlf6fr32sjbgdyv16gl8bmjsqh8xlf6-poppler-utils-0.67.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/jh6c3wv4mpvycvffaw1cfb04izbyljfq-poppler-utils-0.67.0-dev
strip is /nix/store/7iyn7gn33i7xxjgmwf25k20246y6nd9d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jh6c3wv4mpvycvffaw1cfb04izbyljfq-poppler-utils-0.67.0-dev/lib
patching script interpreter paths in /nix/store/jh6c3wv4mpvycvffaw1cfb04izbyljfq-poppler-utils-0.67.0-dev
checking for references to /build in /nix/store/jh6c3wv4mpvycvffaw1cfb04izbyljfq-poppler-utils-0.67.0-dev...
/nix/store/xwlf6fr32sjbgdyv16gl8bmjsqh8xlf6-poppler-utils-0.67.0
```
