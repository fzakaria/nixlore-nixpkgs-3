From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dyncall: init at 1.0
Date: Wed, 16 May 2018 15:47:51 +0000
Message-ID: <40596.c389568320@nixpkgs.nixlore.dev>
In-Reply-To: <40596@nixpkgs.nixlore.dev>
References: <40596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40596#issuecomment-389568320
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40596&attempt_id=a5856dc1-9fcc-4765-8070-b72d511d73fc)

Attempted: dyncall

Partial log (click to expand)
```
mkdir -p /nix/store/b1i707hsal4jphijrg2sj7cm762xmxvy-dyncall-1.0/lib
mkdir -p /nix/store/b1i707hsal4jphijrg2sj7cm762xmxvy-dyncall-1.0/include
cp libdynload_s.a /nix/store/b1i707hsal4jphijrg2sj7cm762xmxvy-dyncall-1.0/lib
cp /private/tmp/nix-build-dyncall-1.0.drv-0/dyncall-1.0/./dynload/dynload.h  /nix/store/b1i707hsal4jphijrg2sj7cm762xmxvy-dyncall-1.0/include
make[1]: Leaving directory '/private/tmp/nix-build-dyncall-1.0.drv-0/dyncall-1.0/dynload'
post-installation fixup
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/b1i707hsal4jphijrg2sj7cm762xmxvy-dyncall-1.0/lib
patching script interpreter paths in /nix/store/b1i707hsal4jphijrg2sj7cm762xmxvy-dyncall-1.0
/nix/store/b1i707hsal4jphijrg2sj7cm762xmxvy-dyncall-1.0
```
