From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kipi-plugins: 5.2.0 -> 5.9.0
Date: Fri, 07 Sep 2018 02:45:53 +0000
Message-ID: <46264.c419303953@nixpkgs.nixlore.dev>
In-Reply-To: <46264@nixpkgs.nixlore.dev>
References: <46264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46264#issuecomment-419303953
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46264&attempt_id=20aa2119-ecd6-4463-9095-efe5cedb5df8)

Attempted: kipi-plugins

Partial log (click to expand)
```
shrinking /nix/store/c02bm243kkaixigw8d3zlvjxqppa3ssa-kipi-plugins-5.9.0/lib/qt-5.11/plugins/kipiplugin_yandexfotki.so
shrinking /nix/store/c02bm243kkaixigw8d3zlvjxqppa3ssa-kipi-plugins-5.9.0/lib/qt-5.11/plugins/kipiplugin_imageshack.so
shrinking /nix/store/c02bm243kkaixigw8d3zlvjxqppa3ssa-kipi-plugins-5.9.0/lib/qt-5.11/plugins/kipiplugin_remotestorage.so
shrinking /nix/store/c02bm243kkaixigw8d3zlvjxqppa3ssa-kipi-plugins-5.9.0/lib/qt-5.11/plugins/kipiplugin_piwigo.so
shrinking /nix/store/c02bm243kkaixigw8d3zlvjxqppa3ssa-kipi-plugins-5.9.0/lib/qt-5.11/plugins/kipiplugin_googleservices.so
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/c02bm243kkaixigw8d3zlvjxqppa3ssa-kipi-plugins-5.9.0/lib
patching script interpreter paths in /nix/store/c02bm243kkaixigw8d3zlvjxqppa3ssa-kipi-plugins-5.9.0
checking for references to /build in /nix/store/c02bm243kkaixigw8d3zlvjxqppa3ssa-kipi-plugins-5.9.0...
postPatchMkspecs
```
