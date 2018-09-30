From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libosinfo: 1.1.0 -> 1.2.0, osinfo-db: 20180903 -> 20180920
Date: Sun, 30 Sep 2018 05:42:24 +0000
Message-ID: <47509.c425696379@nixpkgs.nixlore.dev>
In-Reply-To: <47509@nixpkgs.nixlore.dev>
References: <47509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47509#issuecomment-425696379
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47509&attempt_id=455e9d40-a2d7-4144-8c6c-f58fe987ea40)

Attempted: libosinfo, osinfo-db

Partial log (click to expand)
```
checking for references to /build in /nix/store/smg3wmgwka14km8wrr8y3ky32kvscdl5-libosinfo-1.2.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/7g8j5c2kxy0xz0dzmz8nkrq5g5k4zsbc-libosinfo-1.2.0-dev
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7g8j5c2kxy0xz0dzmz8nkrq5g5k4zsbc-libosinfo-1.2.0-dev/lib
patching script interpreter paths in /nix/store/7g8j5c2kxy0xz0dzmz8nkrq5g5k4zsbc-libosinfo-1.2.0-dev
checking for references to /build in /nix/store/7g8j5c2kxy0xz0dzmz8nkrq5g5k4zsbc-libosinfo-1.2.0-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/19vkyg5zbghwx4id4arrg62srn3m5pg7-libosinfo-1.2.0-devdoc
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/19vkyg5zbghwx4id4arrg62srn3m5pg7-libosinfo-1.2.0-devdoc
checking for references to /build in /nix/store/19vkyg5zbghwx4id4arrg62srn3m5pg7-libosinfo-1.2.0-devdoc...
```
