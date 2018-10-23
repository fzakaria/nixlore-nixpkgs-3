From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zimg: 2.7.5 -> 2.8
Date: Tue, 23 Oct 2018 06:29:46 +0000
Message-ID: <48855.c432111050@nixpkgs.nixlore.dev>
In-Reply-To: <48855@nixpkgs.nixlore.dev>
References: <48855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48855#issuecomment-432111050
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48855&attempt_id=424e3e55-9205-4f4d-a5e7-e416230d6ca1)

Attempted: zimg

Partial log (click to expand)
```
 /nix/store/acnfbicd84bnya2l2dq868b5l482qihw-coreutils-8.30/bin/install -c -m 644 src/zimg/api/zimg.h src/zimg/api/zimg++.hpp '/nix/store/x6n5ym7k6jsfhx9jpjpchi1v1gib333d-zimg-2.8/include'
 /nix/store/acnfbicd84bnya2l2dq868b5l482qihw-coreutils-8.30/bin/mkdir -p '/nix/store/x6n5ym7k6jsfhx9jpjpchi1v1gib333d-zimg-2.8/lib/pkgconfig'
 /nix/store/acnfbicd84bnya2l2dq868b5l482qihw-coreutils-8.30/bin/install -c -m 644 zimg.pc '/nix/store/x6n5ym7k6jsfhx9jpjpchi1v1gib333d-zimg-2.8/lib/pkgconfig'
make[2]: Leaving directory '/private/tmp/nix-build-zimg-2.8.drv-0/source'
make[1]: Leaving directory '/private/tmp/nix-build-zimg-2.8.drv-0/source'
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/x6n5ym7k6jsfhx9jpjpchi1v1gib333d-zimg-2.8/lib
patching script interpreter paths in /nix/store/x6n5ym7k6jsfhx9jpjpchi1v1gib333d-zimg-2.8
/nix/store/x6n5ym7k6jsfhx9jpjpchi1v1gib333d-zimg-2.8
```
