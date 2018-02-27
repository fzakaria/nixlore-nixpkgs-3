From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libraw1394: 2.1.1 -> 2.1.2
Date: Tue, 27 Feb 2018 06:03:05 +0000
Message-ID: <35798.c368757647@nixpkgs.nixlore.dev>
In-Reply-To: <35798@nixpkgs.nixlore.dev>
References: <35798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35798#issuecomment-368757647
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35798&attempt_id=1b807dab-4daa-4a4b-bff5-f8d2d903ac6b)

Partial log (click to expand)
```
shrinking /nix/store/qxim1bskvnx2i91zlyblc62npb2m6yw1-libraw1394-2.1.2/bin/testlibraw
shrinking /nix/store/qxim1bskvnx2i91zlyblc62npb2m6yw1-libraw1394-2.1.2/bin/dumpiso
shrinking /nix/store/qxim1bskvnx2i91zlyblc62npb2m6yw1-libraw1394-2.1.2/bin/sendiso
shrinking /nix/store/qxim1bskvnx2i91zlyblc62npb2m6yw1-libraw1394-2.1.2/lib/libraw1394.so.11.1.0
gzipping man pages under /nix/store/qxim1bskvnx2i91zlyblc62npb2m6yw1-libraw1394-2.1.2/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/qxim1bskvnx2i91zlyblc62npb2m6yw1-libraw1394-2.1.2/lib  /nix/store/qxim1bskvnx2i91zlyblc62npb2m6yw1-libraw1394-2.1.2/bin 
patching script interpreter paths in /nix/store/qxim1bskvnx2i91zlyblc62npb2m6yw1-libraw1394-2.1.2
checking for references to /tmp/nix-build-libraw1394-2.1.2.drv-0 in /nix/store/qxim1bskvnx2i91zlyblc62npb2m6yw1-libraw1394-2.1.2...
/nix/store/qxim1bskvnx2i91zlyblc62npb2m6yw1-libraw1394-2.1.2
```
