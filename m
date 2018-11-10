From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doitlive: 4.0.1 -> 4.1.0
Date: Sat, 10 Nov 2018 08:07:25 +0000
Message-ID: <50143.c437566763@nixpkgs.nixlore.dev>
In-Reply-To: <50143@nixpkgs.nixlore.dev>
References: <50143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50143#issuecomment-437566763
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50143&attempt_id=9e3fc276-1394-4b54-a6b1-3df8c17541ef)

Attempted: doitlive

Partial log (click to expand)
```
  The script doitlive is installed in '/nix/store/l2z65zmcdzdcia850a965vd6n54yfjrb-doitlive-4.1.0/bin' which is not on PATH.
  Consider adding this directory to PATH or, if you prefer to suppress this warning, use --no-warn-script-location.
Successfully installed doitlive-4.1.0
/private/tmp/nix-build-doitlive-4.1.0.drv-0/doitlive-4.1.0
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/l2z65zmcdzdcia850a965vd6n54yfjrb-doitlive-4.1.0/lib  /nix/store/l2z65zmcdzdcia850a965vd6n54yfjrb-doitlive-4.1.0/bin
patching script interpreter paths in /nix/store/l2z65zmcdzdcia850a965vd6n54yfjrb-doitlive-4.1.0
wrapping `/nix/store/l2z65zmcdzdcia850a965vd6n54yfjrb-doitlive-4.1.0/bin/doitlive'...
/nix/store/l2z65zmcdzdcia850a965vd6n54yfjrb-doitlive-4.1.0
```
