From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.fiona: 1.7.13 -> 1.8a2
Date: Wed, 24 Oct 2018 15:39:28 +0000
Message-ID: <49021.c432710639@nixpkgs.nixlore.dev>
In-Reply-To: <49021@nixpkgs.nixlore.dev>
References: <49021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49021#issuecomment-432710639
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49021&attempt_id=ae09678f-8e2f-49aa-974f-0aef937b317f)

Attempted: python36Packages.fiona

Partial log (click to expand)
```
  The script fio is installed in '/nix/store/v2w0ngplr3szb4gq7crry7is2n188jlr-python3.6-Fiona-1.8a2/bin' which is not on PATH.
  Consider adding this directory to PATH or, if you prefer to suppress this warning, use --no-warn-script-location.
Successfully installed Fiona-1.8a2
/private/tmp/nix-build-python3.6-Fiona-1.8a2.drv-0/Fiona-1.8a2
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/v2w0ngplr3szb4gq7crry7is2n188jlr-python3.6-Fiona-1.8a2/lib  /nix/store/v2w0ngplr3szb4gq7crry7is2n188jlr-python3.6-Fiona-1.8a2/bin
patching script interpreter paths in /nix/store/v2w0ngplr3szb4gq7crry7is2n188jlr-python3.6-Fiona-1.8a2
wrapping `/nix/store/v2w0ngplr3szb4gq7crry7is2n188jlr-python3.6-Fiona-1.8a2/bin/fio'...
/nix/store/v2w0ngplr3szb4gq7crry7is2n188jlr-python3.6-Fiona-1.8a2
```
