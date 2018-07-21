From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rdkafka: 0.11.4 -> 0.11.5
Date: Sat, 21 Jul 2018 23:07:33 +0000
Message-ID: <43932.c406829049@nixpkgs.nixlore.dev>
In-Reply-To: <43932@nixpkgs.nixlore.dev>
References: <43932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43932#issuecomment-406829049
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43932&attempt_id=3cf8c853-cf75-4352-bab3-877ef6bc2839)

Attempted: rdkafka

Partial log (click to expand)
```
        install -d $DESTDIR/nix/store/46yk422yirdxjc067yw1ijrshvx4hgrd-rdkafka-0.11.5/lib/pkgconfig ; \
        install -m 0644 rdkafka++-static.pc $DESTDIR/nix/store/46yk422yirdxjc067yw1ijrshvx4hgrd-rdkafka-0.11.5/lib/pkgconfig \
) ; \
(cd $DESTDIR/nix/store/46yk422yirdxjc067yw1ijrshvx4hgrd-rdkafka-0.11.5/lib && ln -sf librdkafka++.1.dylib librdkafka++.dylib)
make[1]: Leaving directory '/private/tmp/nix-build-rdkafka-0.11.5.drv-0/source/src-cpp'
post-installation fixup
strip is /nix/store/8axizw5mf6dx7wip65nbkyrmlkhmjhc5-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/46yk422yirdxjc067yw1ijrshvx4hgrd-rdkafka-0.11.5/lib
patching script interpreter paths in /nix/store/46yk422yirdxjc067yw1ijrshvx4hgrd-rdkafka-0.11.5
/nix/store/46yk422yirdxjc067yw1ijrshvx4hgrd-rdkafka-0.11.5
```
