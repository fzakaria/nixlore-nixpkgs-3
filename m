From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmediainfo: 18.05 -> 18.08
Date: Fri, 07 Sep 2018 01:38:57 +0000
Message-ID: <46255.c419293229@nixpkgs.nixlore.dev>
In-Reply-To: <46255@nixpkgs.nixlore.dev>
References: <46255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46255#issuecomment-419293229
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46255&attempt_id=829030df-10e6-4a0f-b341-e487ae5c125d)

Attempted: libmediainfo

Partial log (click to expand)
```
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/private/tmp/nix-build-libmediainfo-18.08.drv-0/MediaInfoLib/Project/GNU/Library/test'
make[1]: Leaving directory '/private/tmp/nix-build-libmediainfo-18.08.drv-0/MediaInfoLib/Project/GNU/Library/test'
removed '/nix/store/idnhyz2xsqi4q6y3mpp0778lamhgh526-libmediainfo-18.08/lib/pkgconfig/libmediainfo.pc'
'libmediainfo.pc' -> '/nix/store/idnhyz2xsqi4q6y3mpp0778lamhgh526-libmediainfo-18.08/lib/pkgconfig/libmediainfo.pc'
post-installation fixup
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/idnhyz2xsqi4q6y3mpp0778lamhgh526-libmediainfo-18.08/lib
patching script interpreter paths in /nix/store/idnhyz2xsqi4q6y3mpp0778lamhgh526-libmediainfo-18.08
/nix/store/idnhyz2xsqi4q6y3mpp0778lamhgh526-libmediainfo-18.08
```
