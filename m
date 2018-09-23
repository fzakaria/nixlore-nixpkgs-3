From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hdf4: fix build on aarch64-linux
Date: Sun, 23 Sep 2018 09:34:22 +0000
Message-ID: <47209.c423803601@nixpkgs.nixlore.dev>
In-Reply-To: <47209@nixpkgs.nixlore.dev>
References: <47209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47209#issuecomment-423803601
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47209&attempt_id=ddbe02e3-6631-45c3-b081-4f1cc6def605)

Attempted: hdf4

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/zhbynn6mi5jxlp61jpklycayyy5kgwa8-hdf-4.2.14-dev
checking for references to /build in /nix/store/zhbynn6mi5jxlp61jpklycayyy5kgwa8-hdf-4.2.14-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/vggxk22ckcmynvy62l49dm6q8asf8hmg-hdf-4.2.14
shrinking /nix/store/vggxk22ckcmynvy62l49dm6q8asf8hmg-hdf-4.2.14/lib/libmfhdf.so.4.2.14
shrinking /nix/store/vggxk22ckcmynvy62l49dm6q8asf8hmg-hdf-4.2.14/lib/libhdf.so.4.2.14
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vggxk22ckcmynvy62l49dm6q8asf8hmg-hdf-4.2.14/lib
patching script interpreter paths in /nix/store/vggxk22ckcmynvy62l49dm6q8asf8hmg-hdf-4.2.14
checking for references to /build in /nix/store/vggxk22ckcmynvy62l49dm6q8asf8hmg-hdf-4.2.14...
/nix/store/0zrrs4cmiwwpffj03k6qicnyh83h863i-hdf-4.2.14-bin
```
