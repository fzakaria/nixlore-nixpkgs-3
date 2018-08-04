From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] exiv2: bugfix updates
Date: Sat, 04 Aug 2018 17:58:28 +0000
Message-ID: <44466.c410466862@nixpkgs.nixlore.dev>
In-Reply-To: <44466@nixpkgs.nixlore.dev>
References: <44466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44466#issuecomment-410466862
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44466&attempt_id=5984c989-6172-4951-9c53-15f4071b739d)

Attempted: exiv2

Partial log (click to expand)
```
rmdir: failed to remove '/nix/store/9dd89zh08f0synj21nk3lh7vpp963p6s-exiv2-0.26.2018.06.09/lib': Directory not empty
Patching '/nix/store/2f6zg73inm31kskafig630k625mrwdwl-exiv2-0.26.2018.06.09-dev/lib/pkgconfig/exiv2.pc' includedir to output /nix/store/2f6zg73inm31kskafig630k625mrwdwl-exiv2-0.26.2018.06.09-dev
gzipping man pages under /nix/store/9dd89zh08f0synj21nk3lh7vpp963p6s-exiv2-0.26.2018.06.09/share/man/
strip is /nix/store/qfxcr8c4fg7lkybrny9n2sb77bmippdx-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/9dd89zh08f0synj21nk3lh7vpp963p6s-exiv2-0.26.2018.06.09/lib  /nix/store/9dd89zh08f0synj21nk3lh7vpp963p6s-exiv2-0.26.2018.06.09/bin
patching script interpreter paths in /nix/store/9dd89zh08f0synj21nk3lh7vpp963p6s-exiv2-0.26.2018.06.09
strip is /nix/store/qfxcr8c4fg7lkybrny9n2sb77bmippdx-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/2f6zg73inm31kskafig630k625mrwdwl-exiv2-0.26.2018.06.09-dev/lib
patching script interpreter paths in /nix/store/2f6zg73inm31kskafig630k625mrwdwl-exiv2-0.26.2018.06.09-dev
/nix/store/9dd89zh08f0synj21nk3lh7vpp963p6s-exiv2-0.26.2018.06.09
```
