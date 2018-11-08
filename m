From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] you-get: 0.4.1148 -> 0.4.1167
Date: Thu, 08 Nov 2018 17:01:47 +0000
Message-ID: <49917.c437077521@nixpkgs.nixlore.dev>
In-Reply-To: <49917@nixpkgs.nixlore.dev>
References: <49917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49917#issuecomment-437077521
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49917&attempt_id=62fca605-aee9-46f9-b7a0-8f7f1dad6354)

Attempted: you-get

Partial log (click to expand)
```
  The script you-get is installed in '/nix/store/bh4zld2hm0p62qif1m59v9lbxqkwp69a-you-get-0.4.1167/bin' which is not on PATH.
  Consider adding this directory to PATH or, if you prefer to suppress this warning, use --no-warn-script-location.
Successfully installed you-get-0.4.1167
/private/tmp/nix-build-you-get-0.4.1167.drv-0/you-get-0.4.1167
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/bh4zld2hm0p62qif1m59v9lbxqkwp69a-you-get-0.4.1167/lib  /nix/store/bh4zld2hm0p62qif1m59v9lbxqkwp69a-you-get-0.4.1167/bin
patching script interpreter paths in /nix/store/bh4zld2hm0p62qif1m59v9lbxqkwp69a-you-get-0.4.1167
wrapping `/nix/store/bh4zld2hm0p62qif1m59v9lbxqkwp69a-you-get-0.4.1167/bin/you-get'...
/nix/store/bh4zld2hm0p62qif1m59v9lbxqkwp69a-you-get-0.4.1167
```
