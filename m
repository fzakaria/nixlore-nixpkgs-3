From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libosinfo: 1.1.0 -> 1.2.0, osinfo-db: 20180903 -> 20180920
Date: Sat, 29 Sep 2018 05:26:08 +0000
Message-ID: <47509.c425617360@nixpkgs.nixlore.dev>
In-Reply-To: <47509@nixpkgs.nixlore.dev>
References: <47509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47509#issuecomment-425617360
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47509&attempt_id=d9fde567-7286-40df-99d7-01f27342809a)

Attempted: libosinfo, osinfo-db

Partial log (click to expand)
```
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/35m3ksgvnm34ciyzib190sgnhrva32cm-libosinfo-1.2.0-dev/lib
patching script interpreter paths in /nix/store/35m3ksgvnm34ciyzib190sgnhrva32cm-libosinfo-1.2.0-dev
checking for references to /build in /nix/store/35m3ksgvnm34ciyzib190sgnhrva32cm-libosinfo-1.2.0-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/s07vv010p4i3lv12qk5w13zfsazxy80r-libosinfo-1.2.0-devdoc
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/s07vv010p4i3lv12qk5w13zfsazxy80r-libosinfo-1.2.0-devdoc
checking for references to /build in /nix/store/s07vv010p4i3lv12qk5w13zfsazxy80r-libosinfo-1.2.0-devdoc...
/nix/store/hl56h75wy4f7p84ivgnblslaarcciw1p-libosinfo-1.2.0
/nix/store/piksw5hafqv9p2qgkrq80vvznw3v768f-osinfo-db-20180920
```
