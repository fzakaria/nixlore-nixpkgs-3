From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.MLDBM: init at 2.05
Date: Thu, 16 Aug 2018 11:29:15 +0000
Message-ID: <45096.c413514070@nixpkgs.nixlore.dev>
In-Reply-To: <45096@nixpkgs.nixlore.dev>
References: <45096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45096#issuecomment-413514070
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45096&attempt_id=aab6ca83-2db2-4bb3-9f11-bce2b4ddd2c7)

Attempted: perlPackages.MLDBM

Partial log (click to expand)
```
post-installation fixup
Moving /nix/store/pxz20j4hganbwpvfvs5zsbi69gyfy1jr-perl-MLDBM-2.05/share/man/man3 to /nix/store/fr2xp46cikikpfbvvh3d1m436h1gr32m-perl-MLDBM-2.05-devdoc/share/man/man3
Removing empty /nix/store/pxz20j4hganbwpvfvs5zsbi69gyfy1jr-perl-MLDBM-2.05/share/man/ and (possibly) its parents
strip is /nix/store/251fvx4mx9q4zarbca5cciasmn66p668-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/pxz20j4hganbwpvfvs5zsbi69gyfy1jr-perl-MLDBM-2.05/lib
patching script interpreter paths in /nix/store/pxz20j4hganbwpvfvs5zsbi69gyfy1jr-perl-MLDBM-2.05
gzipping man pages under /nix/store/fr2xp46cikikpfbvvh3d1m436h1gr32m-perl-MLDBM-2.05-devdoc/share/man/
strip is /nix/store/251fvx4mx9q4zarbca5cciasmn66p668-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/fr2xp46cikikpfbvvh3d1m436h1gr32m-perl-MLDBM-2.05-devdoc
/nix/store/pxz20j4hganbwpvfvs5zsbi69gyfy1jr-perl-MLDBM-2.05
```
