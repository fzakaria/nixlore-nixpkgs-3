From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitAndTools.svn-all-fast-export: 1.0.11 -> 1.0.12
Date: Tue, 29 May 2018 17:16:10 +0000
Message-ID: <41213.c392861334@nixpkgs.nixlore.dev>
In-Reply-To: <41213@nixpkgs.nixlore.dev>
References: <41213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41213#issuecomment-392861334
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41213&attempt_id=1a92fdfd-ae60-4452-b239-2057a4b649a4)

Attempted: gitAndTools.svn-all-fast-export

Partial log (click to expand)
```
/nix/store/9rpn5vq7miv1hp3wzs4xz92nlrwlskf9-qtbase-5.10.1-dev/bin/qmake -install qinstall ../svn-all-fast-export.app /nix/store/9g36q8a8agb827m1vniz8clhansdb6jb-svn-all-fast-export-1.0.12/bin/svn-all-fast-export.app
strip /nix/store/9g36q8a8agb827m1vniz8clhansdb6jb-svn-all-fast-export-1.0.12/bin/svn-all-fast-export.app/Contents/MacOS/svn-all-fast-export
make[1]: Leaving directory '/private/tmp/nix-build-svn-all-fast-export-1.0.12.drv-0/source/src'
post-installation fixup
strip is /nix/store/r5mcn9vqq80v5pfqp45d7290cis7dwp4-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/9g36q8a8agb827m1vniz8clhansdb6jb-svn-all-fast-export-1.0.12/bin
patching script interpreter paths in /nix/store/9g36q8a8agb827m1vniz8clhansdb6jb-svn-all-fast-export-1.0.12
postPatchMkspecs
postPatchMkspecs
/nix/store/9g36q8a8agb827m1vniz8clhansdb6jb-svn-all-fast-export-1.0.12
```
