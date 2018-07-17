From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zimg: 2.7.4 -> 2.7.5
Date: Tue, 17 Jul 2018 15:15:51 +0000
Message-ID: <43668.c405619472@nixpkgs.nixlore.dev>
In-Reply-To: <43668@nixpkgs.nixlore.dev>
References: <43668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43668#issuecomment-405619472
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43668&attempt_id=82715e83-ab75-43a1-b8a3-9a9b3a0c6a60)

Attempted: zimg

Partial log (click to expand)
```
 /nix/store/4biv886kklq2jbx8ca23krwn66kcp53a-coreutils-8.29/bin/install -c -m 644 src/zimg/api/zimg.h src/zimg/api/zimg++.hpp '/nix/store/wkp49alqfhshq3jka5mrpc2qd378ldsx-zimg-2.7.5/include'
 /nix/store/4biv886kklq2jbx8ca23krwn66kcp53a-coreutils-8.29/bin/mkdir -p '/nix/store/wkp49alqfhshq3jka5mrpc2qd378ldsx-zimg-2.7.5/lib/pkgconfig'
 /nix/store/4biv886kklq2jbx8ca23krwn66kcp53a-coreutils-8.29/bin/install -c -m 644 zimg.pc '/nix/store/wkp49alqfhshq3jka5mrpc2qd378ldsx-zimg-2.7.5/lib/pkgconfig'
make[2]: Leaving directory '/private/tmp/nix-build-zimg-2.7.5.drv-0/source'
make[1]: Leaving directory '/private/tmp/nix-build-zimg-2.7.5.drv-0/source'
post-installation fixup
strip is /nix/store/8axizw5mf6dx7wip65nbkyrmlkhmjhc5-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/wkp49alqfhshq3jka5mrpc2qd378ldsx-zimg-2.7.5/lib
patching script interpreter paths in /nix/store/wkp49alqfhshq3jka5mrpc2qd378ldsx-zimg-2.7.5
/nix/store/wkp49alqfhshq3jka5mrpc2qd378ldsx-zimg-2.7.5
```
