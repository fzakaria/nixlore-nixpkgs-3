From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsndfile: Add patch for CVE-2018-13139
Date: Sat, 22 Sep 2018 17:26:21 +0000
Message-ID: <47160.c423760012@nixpkgs.nixlore.dev>
In-Reply-To: <47160@nixpkgs.nixlore.dev>
References: <47160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47160#issuecomment-423760012
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47160&attempt_id=9f201913-1879-42a8-b9c8-44e45c29006c)

Attempted: libsndfile

Partial log (click to expand)
```
checking for references to /build in /nix/store/yds3kxq3jqi9wcsxvp4ncazjgnb0p9n8-libsndfile-1.0.28...
shrinking RPATHs of ELF executables and libraries in /nix/store/32aw8bkpvx4vg67basy8945gbjxav5fm-libsndfile-1.0.28-man
gzipping man pages under /nix/store/32aw8bkpvx4vg67basy8945gbjxav5fm-libsndfile-1.0.28-man/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/32aw8bkpvx4vg67basy8945gbjxav5fm-libsndfile-1.0.28-man
checking for references to /build in /nix/store/32aw8bkpvx4vg67basy8945gbjxav5fm-libsndfile-1.0.28-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/8zl0b3ik7gl9fmplyjinn67x7z9xb9ky-libsndfile-1.0.28-doc
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/8zl0b3ik7gl9fmplyjinn67x7z9xb9ky-libsndfile-1.0.28-doc
checking for references to /build in /nix/store/8zl0b3ik7gl9fmplyjinn67x7z9xb9ky-libsndfile-1.0.28-doc...
```
