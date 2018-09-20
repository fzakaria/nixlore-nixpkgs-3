From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmediainfo: 18.08 -> 18.08.1
Date: Thu, 20 Sep 2018 18:47:31 +0000
Message-ID: <47030.c423292115@nixpkgs.nixlore.dev>
In-Reply-To: <47030@nixpkgs.nixlore.dev>
References: <47030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47030#issuecomment-423292115
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47030&attempt_id=690ec209-1574-4269-a1d8-7ec46f048bfb)

Attempted: libmediainfo

Partial log (click to expand)
```
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/private/tmp/nix-build-libmediainfo-18.08.1.drv-0/MediaInfoLib/Project/GNU/Library/test'
make[1]: Leaving directory '/private/tmp/nix-build-libmediainfo-18.08.1.drv-0/MediaInfoLib/Project/GNU/Library/test'
removed '/nix/store/81dkwa904shgb62maa83zbxqyacyzrv0-libmediainfo-18.08.1/lib/pkgconfig/libmediainfo.pc'
'libmediainfo.pc' -> '/nix/store/81dkwa904shgb62maa83zbxqyacyzrv0-libmediainfo-18.08.1/lib/pkgconfig/libmediainfo.pc'
post-installation fixup
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/81dkwa904shgb62maa83zbxqyacyzrv0-libmediainfo-18.08.1/lib
patching script interpreter paths in /nix/store/81dkwa904shgb62maa83zbxqyacyzrv0-libmediainfo-18.08.1
/nix/store/81dkwa904shgb62maa83zbxqyacyzrv0-libmediainfo-18.08.1
```
