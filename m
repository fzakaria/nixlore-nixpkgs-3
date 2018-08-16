From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [18.03] libmspack: 0.6alpha -> 0.7.1alpha
Date: Thu, 16 Aug 2018 08:30:57 +0000
Message-ID: <45094.c413468024@nixpkgs.nixlore.dev>
In-Reply-To: <45094@nixpkgs.nixlore.dev>
References: <45094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45094#issuecomment-413468024
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45094&attempt_id=0fbeb024-6920-4e23-bd74-05d4fd44f35e)

Attempted: libmspack

Partial log (click to expand)
```
 /nix/store/5601x6iw0d16a62lf82h8vr2vlr1qvj8-coreutils-8.29/bin/mkdir -p '/nix/store/izimvd85cap30jxrbjxqh5iwdgccb2mz-libmspack-0.7.1alpha/include'
 /nix/store/5601x6iw0d16a62lf82h8vr2vlr1qvj8-coreutils-8.29/bin/install -c -m 644 mspack/mspack.h '/nix/store/izimvd85cap30jxrbjxqh5iwdgccb2mz-libmspack-0.7.1alpha/include'
 /nix/store/5601x6iw0d16a62lf82h8vr2vlr1qvj8-coreutils-8.29/bin/mkdir -p '/nix/store/izimvd85cap30jxrbjxqh5iwdgccb2mz-libmspack-0.7.1alpha/lib/pkgconfig'
 /nix/store/5601x6iw0d16a62lf82h8vr2vlr1qvj8-coreutils-8.29/bin/install -c -m 644 libmspack.pc '/nix/store/izimvd85cap30jxrbjxqh5iwdgccb2mz-libmspack-0.7.1alpha/lib/pkgconfig'
make[1]: Leaving directory '/private/tmp/nix-build-libmspack-0.7.1alpha.drv-0/libmspack-0.7.1alpha'
post-installation fixup
strip is /nix/store/apq9nivzars5hkwfq4pwdwfp89rn3bnl-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/izimvd85cap30jxrbjxqh5iwdgccb2mz-libmspack-0.7.1alpha/lib  /nix/store/izimvd85cap30jxrbjxqh5iwdgccb2mz-libmspack-0.7.1alpha/bin
patching script interpreter paths in /nix/store/izimvd85cap30jxrbjxqh5iwdgccb2mz-libmspack-0.7.1alpha
/nix/store/izimvd85cap30jxrbjxqh5iwdgccb2mz-libmspack-0.7.1alpha
```
