From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmediainfo: 18.03 -> 18.03.1
Date: Sat, 31 Mar 2018 11:05:54 +0000
Message-ID: <38204.c377685141@nixpkgs.nixlore.dev>
In-Reply-To: <38204@nixpkgs.nixlore.dev>
References: <38204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38204#issuecomment-377685141
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38204&attempt_id=99c0cd31-bde4-4b81-b0e9-cdfd254cc641)

Attempted: libmediainfo

Partial log (click to expand)
```
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/private/tmp/nix-build-libmediainfo-18.03.1.drv-0/MediaInfoLib/Project/GNU/Library/test'
make[1]: Leaving directory '/private/tmp/nix-build-libmediainfo-18.03.1.drv-0/MediaInfoLib/Project/GNU/Library/test'
removed '/nix/store/3x98f54mf1q0shyzdcb2xzg1iv31b1im-libmediainfo-18.03.1/lib/pkgconfig/libmediainfo.pc'
'libmediainfo.pc' -> '/nix/store/3x98f54mf1q0shyzdcb2xzg1iv31b1im-libmediainfo-18.03.1/lib/pkgconfig/libmediainfo.pc'
post-installation fixup
strip is /nix/store/0fzpxnsanc02i4jsb1yhchjp4p62b2n3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/3x98f54mf1q0shyzdcb2xzg1iv31b1im-libmediainfo-18.03.1/lib
patching script interpreter paths in /nix/store/3x98f54mf1q0shyzdcb2xzg1iv31b1im-libmediainfo-18.03.1
/nix/store/3x98f54mf1q0shyzdcb2xzg1iv31b1im-libmediainfo-18.03.1
```
