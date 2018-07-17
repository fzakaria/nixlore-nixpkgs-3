From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zimg: 2.7.4 -> 2.7.5
Date: Tue, 17 Jul 2018 15:18:53 +0000
Message-ID: <43668.c405620509@nixpkgs.nixlore.dev>
In-Reply-To: <43668@nixpkgs.nixlore.dev>
References: <43668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43668#issuecomment-405620509
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43668&attempt_id=d09d052c-24d7-48f3-a70f-7c224540a2aa)

Attempted: zimg

Partial log (click to expand)
```
make[2]: Leaving directory '/build/source'
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/9pjnp84l05phlna3awq02iz5p54wzj02-zimg-2.7.5
shrinking /nix/store/9pjnp84l05phlna3awq02iz5p54wzj02-zimg-2.7.5/lib/libzimg.so.2.0.0
strip is /nix/store/90vmpr41dzsx350k5argycaf693hnl1l-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9pjnp84l05phlna3awq02iz5p54wzj02-zimg-2.7.5/lib
patching script interpreter paths in /nix/store/9pjnp84l05phlna3awq02iz5p54wzj02-zimg-2.7.5
checking for references to /build in /nix/store/9pjnp84l05phlna3awq02iz5p54wzj02-zimg-2.7.5...
/nix/store/9pjnp84l05phlna3awq02iz5p54wzj02-zimg-2.7.5
```
