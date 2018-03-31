From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rdkafka: 0.11.3 -> 0.11.4
Date: Sat, 31 Mar 2018 12:56:59 +0000
Message-ID: <38215.c377691252@nixpkgs.nixlore.dev>
In-Reply-To: <38215@nixpkgs.nixlore.dev>
References: <38215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38215#issuecomment-377691252
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38215&attempt_id=cb268908-2bd0-4339-99dc-5ffbe44e8356)

Attempted: rdkafka

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source/src-cpp'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/xrhw0djp5svw4s92yw1d2cr99l58ryv5-rdkafka-0.11.4
shrinking /nix/store/xrhw0djp5svw4s92yw1d2cr99l58ryv5-rdkafka-0.11.4/lib/librdkafka++.so.1
shrinking /nix/store/xrhw0djp5svw4s92yw1d2cr99l58ryv5-rdkafka-0.11.4/lib/librdkafka.so.1
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/xrhw0djp5svw4s92yw1d2cr99l58ryv5-rdkafka-0.11.4/lib
patching script interpreter paths in /nix/store/xrhw0djp5svw4s92yw1d2cr99l58ryv5-rdkafka-0.11.4
checking for references to /build in /nix/store/xrhw0djp5svw4s92yw1d2cr99l58ryv5-rdkafka-0.11.4...
/nix/store/xrhw0djp5svw4s92yw1d2cr99l58ryv5-rdkafka-0.11.4
```
