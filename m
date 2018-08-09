From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] img2pdf init at 0.3.1
Date: Thu, 09 Aug 2018 21:12:58 +0000
Message-ID: <44833.c411898958@nixpkgs.nixlore.dev>
In-Reply-To: <44833@nixpkgs.nixlore.dev>
References: <44833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44833#issuecomment-411898958
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44833&attempt_id=fdd0e979-9528-43cb-9083-dd53baaa94e0)

Attempted: img2pdf

Partial log (click to expand)
```
  The script img2pdf is installed in '/nix/store/hxdjp4ry8phmr0qngp34jdxgfw6y0n2c-img2pdf-0.3.1/bin' which is not on PATH.
  Consider adding this directory to PATH or, if you prefer to suppress this warning, use --no-warn-script-location.
Successfully installed img2pdf-0.3.1
/private/tmp/nix-build-img2pdf-0.3.1.drv-0/img2pdf-0.3.1
post-installation fixup
strip is /nix/store/251fvx4mx9q4zarbca5cciasmn66p668-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/hxdjp4ry8phmr0qngp34jdxgfw6y0n2c-img2pdf-0.3.1/lib  /nix/store/hxdjp4ry8phmr0qngp34jdxgfw6y0n2c-img2pdf-0.3.1/bin
patching script interpreter paths in /nix/store/hxdjp4ry8phmr0qngp34jdxgfw6y0n2c-img2pdf-0.3.1
wrapping `/nix/store/hxdjp4ry8phmr0qngp34jdxgfw6y0n2c-img2pdf-0.3.1/bin/img2pdf'...
/nix/store/hxdjp4ry8phmr0qngp34jdxgfw6y0n2c-img2pdf-0.3.1
```
