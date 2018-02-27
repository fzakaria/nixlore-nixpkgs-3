From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hiawatha: 10.5 -> 10.7
Date: Tue, 27 Feb 2018 02:42:12 +0000
Message-ID: <35702.c368727500@nixpkgs.nixlore.dev>
In-Reply-To: <35702@nixpkgs.nixlore.dev>
References: <35702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35702#issuecomment-368727500
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35702&attempt_id=658455a5-677b-48ca-8614-906573b310ad)

Partial log (click to expand)
```
-- Installing: /nix/store/sr8z8hrvx825ic6syq5b635rbccygijv-hiawatha-10.7/nix/store/sr8z8hrvx825ic6syq5b635rbccygijv-hiawatha-10.7/lib/hiawatha/libmbedcrypto.2.6.0.dylib
-- Installing: /nix/store/sr8z8hrvx825ic6syq5b635rbccygijv-hiawatha-10.7/nix/store/sr8z8hrvx825ic6syq5b635rbccygijv-hiawatha-10.7/lib/hiawatha/libmbedcrypto.0.dylib
-- Installing: /nix/store/sr8z8hrvx825ic6syq5b635rbccygijv-hiawatha-10.7/nix/store/sr8z8hrvx825ic6syq5b635rbccygijv-hiawatha-10.7/lib/hiawatha/libmbedcrypto.dylib
post-installation fixup
gzipping man pages under /nix/store/sr8z8hrvx825ic6syq5b635rbccygijv-hiawatha-10.7/share/man/
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/sr8z8hrvx825ic6syq5b635rbccygijv-hiawatha-10.7/lib  /nix/store/sr8z8hrvx825ic6syq5b635rbccygijv-hiawatha-10.7/bin  /nix/store/sr8z8hrvx825ic6syq5b635rbccygijv-hiawatha-10.7/sbin
patching script interpreter paths in /nix/store/sr8z8hrvx825ic6syq5b635rbccygijv-hiawatha-10.7
moving /nix/store/sr8z8hrvx825ic6syq5b635rbccygijv-hiawatha-10.7/sbin/* to /nix/store/sr8z8hrvx825ic6syq5b635rbccygijv-hiawatha-10.7/bin
/nix/store/sr8z8hrvx825ic6syq5b635rbccygijv-hiawatha-10.7
```
