From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmediainfo: 18.03.1 -> 18.05
Date: Mon, 14 May 2018 09:07:00 +0000
Message-ID: <40482.c388748345@nixpkgs.nixlore.dev>
In-Reply-To: <40482@nixpkgs.nixlore.dev>
References: <40482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40482#issuecomment-388748345
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40482&attempt_id=c5b2db0e-053e-425f-918b-7e8e03fbfb50)

Attempted: libmediainfo

Partial log (click to expand)
```
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/private/tmp/nix-build-libmediainfo-18.05.drv-0/MediaInfoLib/Project/GNU/Library/test'
make[1]: Leaving directory '/private/tmp/nix-build-libmediainfo-18.05.drv-0/MediaInfoLib/Project/GNU/Library/test'
removed '/nix/store/a0iwrnkj0dhvz356s9zwzpibh41cwcam-libmediainfo-18.05/lib/pkgconfig/libmediainfo.pc'
'libmediainfo.pc' -> '/nix/store/a0iwrnkj0dhvz356s9zwzpibh41cwcam-libmediainfo-18.05/lib/pkgconfig/libmediainfo.pc'
post-installation fixup
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/a0iwrnkj0dhvz356s9zwzpibh41cwcam-libmediainfo-18.05/lib
patching script interpreter paths in /nix/store/a0iwrnkj0dhvz356s9zwzpibh41cwcam-libmediainfo-18.05
/nix/store/a0iwrnkj0dhvz356s9zwzpibh41cwcam-libmediainfo-18.05
```
