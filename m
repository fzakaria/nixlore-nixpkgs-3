From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packet: v20161215 -> v2.2.2
Date: Sun, 02 Sep 2018 00:26:18 +0000
Message-ID: <45923.c417896408@nixpkgs.nixlore.dev>
In-Reply-To: <45923@nixpkgs.nixlore.dev>
References: <45923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45923#issuecomment-417896408
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45923&attempt_id=44431d9f-2d4b-4aae-8794-866ea9b01845)

Attempted: packet

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/fz8q5adxsbvdcjx8v7z4q4691plzqrhd-packet-v2.2.2-bin
shrinking /nix/store/fz8q5adxsbvdcjx8v7z4q4691plzqrhd-packet-v2.2.2-bin/bin/packet
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fz8q5adxsbvdcjx8v7z4q4691plzqrhd-packet-v2.2.2-bin/bin
patching script interpreter paths in /nix/store/fz8q5adxsbvdcjx8v7z4q4691plzqrhd-packet-v2.2.2-bin
checking for references to /build in /nix/store/fz8q5adxsbvdcjx8v7z4q4691plzqrhd-packet-v2.2.2-bin...
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
/nix/store/fz8q5adxsbvdcjx8v7z4q4691plzqrhd-packet-v2.2.2-bin
```
