From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Backport #41213: gitAndTools.svn-all-fast-export: 1.0.11 -> 1.0.12
Date: Tue, 29 May 2018 16:59:03 +0000
Message-ID: <41214.c392853984@nixpkgs.nixlore.dev>
In-Reply-To: <41214@nixpkgs.nixlore.dev>
References: <41214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41214#issuecomment-392853984
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41214&attempt_id=5df1027b-07e4-481b-b440-3be250eee6df)

Attempted: gitAndTools.svn-all-fast-export

Partial log (click to expand)
```
/nix/store/i2kqv4a8hqz4mi86d2wh34y70v3cdskr-qtbase-5.10.1-dev/bin/qmake -install qinstall ../svn-all-fast-export.app /nix/store/3zigy0m65325fsjx22ikbisc7my0rs79-svn-all-fast-export-1.0.12/bin/svn-all-fast-export.app
strip /nix/store/3zigy0m65325fsjx22ikbisc7my0rs79-svn-all-fast-export-1.0.12/bin/svn-all-fast-export.app/Contents/MacOS/svn-all-fast-export
make[1]: Leaving directory '/private/tmp/nix-build-svn-all-fast-export-1.0.12.drv-0/source/src'
post-installation fixup
strip is /nix/store/wpnjl52wixb6jln26c9n3mfwq63pv8g4-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/3zigy0m65325fsjx22ikbisc7my0rs79-svn-all-fast-export-1.0.12/bin
patching script interpreter paths in /nix/store/3zigy0m65325fsjx22ikbisc7my0rs79-svn-all-fast-export-1.0.12
postPatchMkspecs
postPatchMkspecs
/nix/store/3zigy0m65325fsjx22ikbisc7my0rs79-svn-all-fast-export-1.0.12
```
