From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rdkafka: 0.9.5 -> 0.11.3
Date: Wed, 28 Feb 2018 03:43:51 +0000
Message-ID: <35991.c369111868@nixpkgs.nixlore.dev>
In-Reply-To: <35991@nixpkgs.nixlore.dev>
References: <35991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35991#issuecomment-369111868
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35991&attempt_id=2a262db0-1760-46d7-b17d-fa0b45e4de2c)

Partial log (click to expand)
```
	install -d $DESTDIR/nix/store/83scm46zljad8yjbrm08w2db0x6gapqb-rdkafka-0.11.3/lib/pkgconfig ; \
	install -m 0644 rdkafka++.pc $DESTDIR/nix/store/83scm46zljad8yjbrm08w2db0x6gapqb-rdkafka-0.11.3/lib/pkgconfig \
) ; \
(cd $DESTDIR/nix/store/83scm46zljad8yjbrm08w2db0x6gapqb-rdkafka-0.11.3/lib && ln -sf librdkafka++.1.dylib librdkafka++.dylib)
make[1]: Leaving directory '/private/tmp/nix-build-rdkafka-0.11.3.drv-0/source/src-cpp'
post-installation fixup
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/83scm46zljad8yjbrm08w2db0x6gapqb-rdkafka-0.11.3/lib
patching script interpreter paths in /nix/store/83scm46zljad8yjbrm08w2db0x6gapqb-rdkafka-0.11.3
/nix/store/83scm46zljad8yjbrm08w2db0x6gapqb-rdkafka-0.11.3
```
