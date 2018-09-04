From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgsf: 1.14.42 -> 1.14.44
Date: Tue, 04 Sep 2018 20:10:32 +0000
Message-ID: <46054.c418501678@nixpkgs.nixlore.dev>
In-Reply-To: <46054@nixpkgs.nixlore.dev>
References: <46054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46054#issuecomment-418501678
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46054&attempt_id=8989ca15-93de-44c1-a76d-0b6e54e8f7e8)

Attempted: libgsf

Partial log (click to expand)
```
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/km63rlf1xz36dbfs2250yd4g5gz2743m-libgsf-1.14.44/lib  /nix/store/km63rlf1xz36dbfs2250yd4g5gz2743m-libgsf-1.14.44/bin
patching script interpreter paths in /nix/store/km63rlf1xz36dbfs2250yd4g5gz2743m-libgsf-1.14.44
checking for references to /build in /nix/store/km63rlf1xz36dbfs2250yd4g5gz2743m-libgsf-1.14.44...
shrinking RPATHs of ELF executables and libraries in /nix/store/fwk4cjbl9ji76c7n44cgb44c6133840b-libgsf-1.14.44-dev
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fwk4cjbl9ji76c7n44cgb44c6133840b-libgsf-1.14.44-dev/lib
patching script interpreter paths in /nix/store/fwk4cjbl9ji76c7n44cgb44c6133840b-libgsf-1.14.44-dev
checking for references to /build in /nix/store/fwk4cjbl9ji76c7n44cgb44c6133840b-libgsf-1.14.44-dev...
/nix/store/km63rlf1xz36dbfs2250yd4g5gz2743m-libgsf-1.14.44
```
