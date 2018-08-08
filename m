From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] utf8proc: 2.1.1 -> 2.2.0
Date: Wed, 08 Aug 2018 06:29:25 +0000
Message-ID: <44672.c411300446@nixpkgs.nixlore.dev>
In-Reply-To: <44672@nixpkgs.nixlore.dev>
References: <44672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44672#issuecomment-411300446
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44672&attempt_id=6c38cdab-dfc7-441e-ba9b-f3c0691b700f)

Attempted: utf8proc

Partial log (click to expand)
```
install -m 644 utf8proc.h /nix/store/kgi4riwm6sfcxb44mzhkr9j4jvp9yz1k-utf8proc-2.2.0/include
mkdir -m 755 -p /nix/store/kgi4riwm6sfcxb44mzhkr9j4jvp9yz1k-utf8proc-2.2.0/lib
install -m 644 libutf8proc.a /nix/store/kgi4riwm6sfcxb44mzhkr9j4jvp9yz1k-utf8proc-2.2.0/lib
install -m 755 libutf8proc.2.dylib /nix/store/kgi4riwm6sfcxb44mzhkr9j4jvp9yz1k-utf8proc-2.2.0/lib
ln -f -s libutf8proc.2.dylib /nix/store/kgi4riwm6sfcxb44mzhkr9j4jvp9yz1k-utf8proc-2.2.0/lib/libutf8proc.dylib
post-installation fixup
strip is /nix/store/qfxcr8c4fg7lkybrny9n2sb77bmippdx-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/kgi4riwm6sfcxb44mzhkr9j4jvp9yz1k-utf8proc-2.2.0/lib
patching script interpreter paths in /nix/store/kgi4riwm6sfcxb44mzhkr9j4jvp9yz1k-utf8proc-2.2.0
/nix/store/kgi4riwm6sfcxb44mzhkr9j4jvp9yz1k-utf8proc-2.2.0
```
