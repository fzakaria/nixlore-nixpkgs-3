From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flexget: 2.14.18 -> 2.14.21
Date: Thu, 20 Sep 2018 20:54:54 +0000
Message-ID: <47053.c423329883@nixpkgs.nixlore.dev>
In-Reply-To: <47053@nixpkgs.nixlore.dev>
References: <47053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47053#issuecomment-423329883
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47053&attempt_id=a2f73d10-e71b-4276-b5f2-f64aa23f0679)

Attempted: flexget

Partial log (click to expand)
```
  Consider adding this directory to PATH or, if you prefer to suppress this warning, use --no-warn-script-location.
Successfully installed FlexGet-2.14.21
/private/tmp/nix-build-FlexGet-2.14.21.drv-0/FlexGet-2.14.21
glibPreFixupPhase
post-installation fixup
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/ciq9khkxl91c0j0460ii1mrglq459qax-FlexGet-2.14.21/lib  /nix/store/ciq9khkxl91c0j0460ii1mrglq459qax-FlexGet-2.14.21/bin
patching script interpreter paths in /nix/store/ciq9khkxl91c0j0460ii1mrglq459qax-FlexGet-2.14.21
wrapping `/nix/store/ciq9khkxl91c0j0460ii1mrglq459qax-FlexGet-2.14.21/bin/flexget-headless'...
wrapping `/nix/store/ciq9khkxl91c0j0460ii1mrglq459qax-FlexGet-2.14.21/bin/flexget'...
```
