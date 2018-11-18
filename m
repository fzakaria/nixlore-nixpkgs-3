From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Repology fixes
Date: Sun, 18 Nov 2018 01:27:28 +0000
Message-ID: <50528.c439660291@nixpkgs.nixlore.dev>
In-Reply-To: <50528@nixpkgs.nixlore.dev>
References: <50528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50528#issuecomment-439660291
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50528&attempt_id=e76d4387-5ade-4815-85ee-a449ee12f02c)

Attempted: ario, gtkspell3

The following builds were skipped because they don't evaluate on x86_64-darwin: createrepo_c, feedreader, fwts, gImageReader, librepo, libskk, libsolv, ostree

Partial log (click to expand)
```
/nix/store/c9kil87pwkravf0ck4yka3y11z8kjanz-ario-1.6/lib/ario/plugins/libfilesystem.0.dylib: fixing dylib
/nix/store/c9kil87pwkravf0ck4yka3y11z8kjanz-ario-1.6/lib/ario/plugins/libinformation.0.dylib: fixing dylib
/nix/store/c9kil87pwkravf0ck4yka3y11z8kjanz-ario-1.6/lib/ario/plugins/libmmkeys.0.dylib: fixing dylib
/nix/store/c9kil87pwkravf0ck4yka3y11z8kjanz-ario-1.6/lib/ario/plugins/libradios.0.dylib: fixing dylib
/nix/store/c9kil87pwkravf0ck4yka3y11z8kjanz-ario-1.6/lib/ario/plugins/libfilesystem.0.dylib: fixing dylib
/nix/store/c9kil87pwkravf0ck4yka3y11z8kjanz-ario-1.6/lib/ario/plugins/libinformation.0.dylib: fixing dylib
/nix/store/c9kil87pwkravf0ck4yka3y11z8kjanz-ario-1.6/lib/ario/plugins/libmmkeys.0.dylib: fixing dylib
/nix/store/c9kil87pwkravf0ck4yka3y11z8kjanz-ario-1.6/lib/ario/plugins/libradios.0.dylib: fixing dylib
/nix/store/c9kil87pwkravf0ck4yka3y11z8kjanz-ario-1.6
/nix/store/qlv354y6in8daicqlxffbbq3ikfsl58v-gtkspell-3.0.10
```
