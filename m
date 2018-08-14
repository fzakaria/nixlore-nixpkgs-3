From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flint: Add darwin support
Date: Tue, 14 Aug 2018 07:51:45 +0000
Message-ID: <45004.c412785744@nixpkgs.nixlore.dev>
In-Reply-To: <45004@nixpkgs.nixlore.dev>
References: <45004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45004#issuecomment-412785744
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45004&attempt_id=9ab21886-7a05-45a8-a63d-fd6dd8f04b5f)

Attempted: flint

Partial log (click to expand)
```
cp flintxx/*.h "/nix/store/5ixa3w41bak4w40xzc78jjcgvsi33z6f-flint-2.5.2/include/flint/flintxx"
cp *xx.h "/nix/store/5ixa3w41bak4w40xzc78jjcgvsi33z6f-flint-2.5.2/include/flint"
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/5ixa3w41bak4w40xzc78jjcgvsi33z6f-flint-2.5.2
shrinking /nix/store/5ixa3w41bak4w40xzc78jjcgvsi33z6f-flint-2.5.2/lib/libflint.so.13.5.2
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5ixa3w41bak4w40xzc78jjcgvsi33z6f-flint-2.5.2/lib
patching script interpreter paths in /nix/store/5ixa3w41bak4w40xzc78jjcgvsi33z6f-flint-2.5.2
checking for references to /build in /nix/store/5ixa3w41bak4w40xzc78jjcgvsi33z6f-flint-2.5.2...
/nix/store/5ixa3w41bak4w40xzc78jjcgvsi33z6f-flint-2.5.2
```
