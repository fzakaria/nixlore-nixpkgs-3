From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gfan: 0.6 -> 0.6.2
Date: Thu, 08 Mar 2018 16:14:40 +0000
Message-ID: <36531.c371536392@nixpkgs.nixlore.dev>
In-Reply-To: <36531@nixpkgs.nixlore.dev>
References: <36531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36531#issuecomment-371536392
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36531&attempt_id=87dd606c-6c36-4922-87df-09bdb39a8f16)

Partial log (click to expand)
```
ln -s gfan gfan_list
ln -s gfan gfan_version
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/gdzrfmvi5x26is0hbv0yyg5s61cxm7dy-gfan-0.6.2
shrinking /nix/store/gdzrfmvi5x26is0hbv0yyg5s61cxm7dy-gfan-0.6.2/bin/gfan
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/gdzrfmvi5x26is0hbv0yyg5s61cxm7dy-gfan-0.6.2/bin 
patching script interpreter paths in /nix/store/gdzrfmvi5x26is0hbv0yyg5s61cxm7dy-gfan-0.6.2
checking for references to /tmp/nix-build-gfan-0.6.2.drv-0 in /nix/store/gdzrfmvi5x26is0hbv0yyg5s61cxm7dy-gfan-0.6.2...
/nix/store/gdzrfmvi5x26is0hbv0yyg5s61cxm7dy-gfan-0.6.2
```
