From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nghttp2: backport fix for CVE-2018-1000168 [18.03]
Date: Mon, 09 Jul 2018 21:45:26 +0000
Message-ID: <42888.c403630539@nixpkgs.nixlore.dev>
In-Reply-To: <42888@nixpkgs.nixlore.dev>
References: <42888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42888#issuecomment-403630539
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42888&attempt_id=07e814d6-59c5-491c-8a59-21d769badace)

Attempted: nghttp2

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/06ykli3dm798jxxsw9fqaj4yg2752656-nghttp2-1.24.0-dev/lib
patching script interpreter paths in /nix/store/06ykli3dm798jxxsw9fqaj4yg2752656-nghttp2-1.24.0-dev
checking for references to /build in /nix/store/06ykli3dm798jxxsw9fqaj4yg2752656-nghttp2-1.24.0-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/66vm9qzpynmlysi410rnz1l544pf9mxy-nghttp2-1.24.0-lib
shrinking /nix/store/66vm9qzpynmlysi410rnz1l544pf9mxy-nghttp2-1.24.0-lib/lib/libnghttp2.so.14.13.3
strip is /nix/store/ppn001bfygzlqx4h50n9zgxc3kqv2d6k-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/66vm9qzpynmlysi410rnz1l544pf9mxy-nghttp2-1.24.0-lib/lib
patching script interpreter paths in /nix/store/66vm9qzpynmlysi410rnz1l544pf9mxy-nghttp2-1.24.0-lib
checking for references to /build in /nix/store/66vm9qzpynmlysi410rnz1l544pf9mxy-nghttp2-1.24.0-lib...
/nix/store/3216cki4wjl7gmgapvxyw943ax9nx39c-nghttp2-1.24.0-bin
```
