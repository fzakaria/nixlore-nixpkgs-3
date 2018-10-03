From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libimagequant: init at 2.12.1
Date: Wed, 03 Oct 2018 08:26:42 +0000
Message-ID: <47500.c426552968@nixpkgs.nixlore.dev>
In-Reply-To: <47500@nixpkgs.nixlore.dev>
References: <47500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47500#issuecomment-426552968
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47500&attempt_id=38f1c852-fd61-41a7-9b18-4ccdd69fbdb9)

Attempted: libimagequant

Partial log (click to expand)
```
install -m 644 imagequant.pc /nix/store/0l4zwbq7n4rkqiia0jcv8waq0hdqhnxa-libimagequant-2.12.1/lib/pkgconfig/imagequant.pc
install -m 644 libimagequant.h /nix/store/0l4zwbq7n4rkqiia0jcv8waq0hdqhnxa-libimagequant-2.12.1/include/libimagequant.h
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/0l4zwbq7n4rkqiia0jcv8waq0hdqhnxa-libimagequant-2.12.1
shrinking /nix/store/0l4zwbq7n4rkqiia0jcv8waq0hdqhnxa-libimagequant-2.12.1/lib/libimagequant.so.0
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0l4zwbq7n4rkqiia0jcv8waq0hdqhnxa-libimagequant-2.12.1/lib
patching script interpreter paths in /nix/store/0l4zwbq7n4rkqiia0jcv8waq0hdqhnxa-libimagequant-2.12.1
checking for references to /build in /nix/store/0l4zwbq7n4rkqiia0jcv8waq0hdqhnxa-libimagequant-2.12.1...
/nix/store/0l4zwbq7n4rkqiia0jcv8waq0hdqhnxa-libimagequant-2.12.1
```
