From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Unbreak gv (fixes #34841)
Date: Sat, 19 May 2018 16:56:24 +0000
Message-ID: <40658.c390418023@nixpkgs.nixlore.dev>
In-Reply-To: <40658@nixpkgs.nixlore.dev>
References: <40658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40658#issuecomment-390418023
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40658&attempt_id=c653e4c8-077c-43d6-8efc-72c3ea60d396)

Attempted: gv

Partial log (click to expand)
```
make[1]: Leaving directory '/build/gv-3.7.4'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/5fbjmqi1rcrbx1qliymwg04kgzh1sm27-gv-3.7.4
shrinking /nix/store/5fbjmqi1rcrbx1qliymwg04kgzh1sm27-gv-3.7.4/bin/gv
gzipping man pages under /nix/store/5fbjmqi1rcrbx1qliymwg04kgzh1sm27-gv-3.7.4/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5fbjmqi1rcrbx1qliymwg04kgzh1sm27-gv-3.7.4/bin
patching script interpreter paths in /nix/store/5fbjmqi1rcrbx1qliymwg04kgzh1sm27-gv-3.7.4
/nix/store/5fbjmqi1rcrbx1qliymwg04kgzh1sm27-gv-3.7.4/bin/gv-update-userconfig: interpreter directive changed from " /usr/bin/perl" to "/nix/store/cxdmh98g0lvl1dyq304c1lq7f90dh01f-perl-5.24.3/bin/perl"
checking for references to /build in /nix/store/5fbjmqi1rcrbx1qliymwg04kgzh1sm27-gv-3.7.4...
```
