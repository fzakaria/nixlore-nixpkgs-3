From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zimg: 2.7 -> 2.7.4
Date: Wed, 28 Feb 2018 05:25:50 +0000
Message-ID: <36105.c369125719@nixpkgs.nixlore.dev>
In-Reply-To: <36105@nixpkgs.nixlore.dev>
References: <36105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36105#issuecomment-369125719
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36105&attempt_id=c2d70855-c91e-41d2-9263-37c640f0d01f)

Partial log (click to expand)
```
 /nix/store/6b3jzg40vibmrjg85i46vvidyy915428-coreutils-8.29/bin/install -c -m 644 src/zimg/api/zimg.h src/zimg/api/zimg++.hpp '/nix/store/3lz6lpwhsz90jr54ndkqkk3qgg3hndpa-zimg-2.7.4/include'
 /nix/store/6b3jzg40vibmrjg85i46vvidyy915428-coreutils-8.29/bin/mkdir -p '/nix/store/3lz6lpwhsz90jr54ndkqkk3qgg3hndpa-zimg-2.7.4/lib/pkgconfig'
 /nix/store/6b3jzg40vibmrjg85i46vvidyy915428-coreutils-8.29/bin/install -c -m 644 zimg.pc '/nix/store/3lz6lpwhsz90jr54ndkqkk3qgg3hndpa-zimg-2.7.4/lib/pkgconfig'
make[2]: Leaving directory '/private/tmp/nix-build-zimg-2.7.4.drv-0/source'
make[1]: Leaving directory '/private/tmp/nix-build-zimg-2.7.4.drv-0/source'
post-installation fixup
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/3lz6lpwhsz90jr54ndkqkk3qgg3hndpa-zimg-2.7.4/lib
patching script interpreter paths in /nix/store/3lz6lpwhsz90jr54ndkqkk3qgg3hndpa-zimg-2.7.4
/nix/store/3lz6lpwhsz90jr54ndkqkk3qgg3hndpa-zimg-2.7.4
```
