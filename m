From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rdkafka: 0.11.3 -> 0.11.4
Date: Sat, 31 Mar 2018 12:55:16 +0000
Message-ID: <38215.c377691154@nixpkgs.nixlore.dev>
In-Reply-To: <38215@nixpkgs.nixlore.dev>
References: <38215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38215#issuecomment-377691154
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38215&attempt_id=e4ce08cf-a0fd-498a-b5b0-67fd32d9df82)

Attempted: rdkafka

Partial log (click to expand)
```
        install -d $DESTDIR/nix/store/y3bsrxzk3lidx9khc61g555cl5xpxlfq-rdkafka-0.11.4/lib/pkgconfig ; \
        install -m 0644 rdkafka++-static.pc $DESTDIR/nix/store/y3bsrxzk3lidx9khc61g555cl5xpxlfq-rdkafka-0.11.4/lib/pkgconfig \
) ; \
(cd $DESTDIR/nix/store/y3bsrxzk3lidx9khc61g555cl5xpxlfq-rdkafka-0.11.4/lib && ln -sf librdkafka++.1.dylib librdkafka++.dylib)
make[1]: Leaving directory '/private/tmp/nix-build-rdkafka-0.11.4.drv-0/source/src-cpp'
post-installation fixup
strip is /nix/store/0fzpxnsanc02i4jsb1yhchjp4p62b2n3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/y3bsrxzk3lidx9khc61g555cl5xpxlfq-rdkafka-0.11.4/lib
patching script interpreter paths in /nix/store/y3bsrxzk3lidx9khc61g555cl5xpxlfq-rdkafka-0.11.4
/nix/store/y3bsrxzk3lidx9khc61g555cl5xpxlfq-rdkafka-0.11.4
```
