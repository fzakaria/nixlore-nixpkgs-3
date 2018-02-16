From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arangodb: 3.2.3 -> 3.3.3
Date: Fri, 16 Feb 2018 23:40:40 +0000
Message-ID: <35060.c366390003@nixpkgs.nixlore.dev>
In-Reply-To: <35060@nixpkgs.nixlore.dev>
References: <35060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35060#issuecomment-366390003
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35060&attempt_id=7de8b0aa-fb63-4ce9-a35c-122da35ccddb)

Partial log (click to expand)
```
shrinking /nix/store/g9pw3jsca9nm4rpx03z239q9r8al80rv-arangodb-3.3.3/bin/arangorestore
shrinking /nix/store/g9pw3jsca9nm4rpx03z239q9r8al80rv-arangodb-3.3.3/bin/arangosh
shrinking /nix/store/g9pw3jsca9nm4rpx03z239q9r8al80rv-arangodb-3.3.3/bin/arangovpack
shrinking /nix/store/g9pw3jsca9nm4rpx03z239q9r8al80rv-arangodb-3.3.3/sbin/arangod
gzipping man pages under /nix/store/g9pw3jsca9nm4rpx03z239q9r8al80rv-arangodb-3.3.3/share/man/
strip is /nix/store/adidfx4pa7vmvby0gjqqmiwg2x49yr27-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/g9pw3jsca9nm4rpx03z239q9r8al80rv-arangodb-3.3.3/bin  /nix/store/g9pw3jsca9nm4rpx03z239q9r8al80rv-arangodb-3.3.3/sbin
patching script interpreter paths in /nix/store/g9pw3jsca9nm4rpx03z239q9r8al80rv-arangodb-3.3.3
checking for references to /build in /nix/store/g9pw3jsca9nm4rpx03z239q9r8al80rv-arangodb-3.3.3...
moving /nix/store/g9pw3jsca9nm4rpx03z239q9r8al80rv-arangodb-3.3.3/sbin/* to /nix/store/g9pw3jsca9nm4rpx03z239q9r8al80rv-arangodb-3.3.3/bin
```
