From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libedit: 20160903-3.1 -> 20170329-3.1
Date: Tue, 27 Feb 2018 05:28:04 +0000
Message-ID: <35763.c368752127@nixpkgs.nixlore.dev>
In-Reply-To: <35763@nixpkgs.nixlore.dev>
References: <35763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35763#issuecomment-368752127
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35763&attempt_id=363a6717-c5e3-4e62-9e48-454a043149c6)

Partial log (click to expand)
```
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/4isvx8q6dgc0i2lx7l83w974maqmsv5d-libedit-20170329-3.1/lib
patching script interpreter paths in /nix/store/4isvx8q6dgc0i2lx7l83w974maqmsv5d-libedit-20170329-3.1
checking for references to /build in /nix/store/4isvx8q6dgc0i2lx7l83w974maqmsv5d-libedit-20170329-3.1...
shrinking RPATHs of ELF executables and libraries in /nix/store/pzc418qbkd3ph3j2b7klwk6wsjl4k50k-libedit-20170329-3.1-dev
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/pzc418qbkd3ph3j2b7klwk6wsjl4k50k-libedit-20170329-3.1-dev/lib
patching script interpreter paths in /nix/store/pzc418qbkd3ph3j2b7klwk6wsjl4k50k-libedit-20170329-3.1-dev
checking for references to /build in /nix/store/pzc418qbkd3ph3j2b7klwk6wsjl4k50k-libedit-20170329-3.1-dev...
/nix/store/4isvx8q6dgc0i2lx7l83w974maqmsv5d-libedit-20170329-3.1
```
