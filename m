From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] whipper: replace morituri
Date: Thu, 13 Sep 2018 21:05:23 +0000
Message-ID: <46609.c421152979@nixpkgs.nixlore.dev>
In-Reply-To: <46609@nixpkgs.nixlore.dev>
References: <46609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46609#issuecomment-421152979
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46609&attempt_id=bfe04a8c-a040-40ac-9797-949dd610e282)

Attempted: accuraterip-checksum, whipper

Partial log (click to expand)
```
/build/source
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/jxlli38im03fmz7dzcrv4y610p79rfyl-whipper-0.7.0
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jxlli38im03fmz7dzcrv4y610p79rfyl-whipper-0.7.0/lib  /nix/store/jxlli38im03fmz7dzcrv4y610p79rfyl-whipper-0.7.0/bin
patching script interpreter paths in /nix/store/jxlli38im03fmz7dzcrv4y610p79rfyl-whipper-0.7.0
checking for references to /build in /nix/store/jxlli38im03fmz7dzcrv4y610p79rfyl-whipper-0.7.0...
wrapping `/nix/store/jxlli38im03fmz7dzcrv4y610p79rfyl-whipper-0.7.0/bin/whipper'...
/nix/store/yj5qxfa3x33mcf7zvb19zyq5q4j2il9g-accuraterip-checksum-1.5
/nix/store/jxlli38im03fmz7dzcrv4y610p79rfyl-whipper-0.7.0
```
