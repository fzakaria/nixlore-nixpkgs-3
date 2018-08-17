From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghp-import: 0.4.1 -> 0.5.5
Date: Fri, 17 Aug 2018 10:26:37 +0000
Message-ID: <45233.c413824395@nixpkgs.nixlore.dev>
In-Reply-To: <45233@nixpkgs.nixlore.dev>
References: <45233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45233#issuecomment-413824395
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45233&attempt_id=d154fea7-088d-4728-978f-d36c29f3bb61)

Attempted: ghp-import

Partial log (click to expand)
```
  The script ghp-import is installed in '/nix/store/vvn2k7caxgqwddwjvb2azgqhfd00069y-ghp-import-0.5.5/bin' which is not on PATH.
  Consider adding this directory to PATH or, if you prefer to suppress this warning, use --no-warn-script-location.
Successfully installed ghp-import-0.5.5
/private/tmp/nix-build-ghp-import-0.5.5.drv-0/ghp-import-0.5.5
post-installation fixup
strip is /nix/store/251fvx4mx9q4zarbca5cciasmn66p668-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/vvn2k7caxgqwddwjvb2azgqhfd00069y-ghp-import-0.5.5/lib  /nix/store/vvn2k7caxgqwddwjvb2azgqhfd00069y-ghp-import-0.5.5/bin
patching script interpreter paths in /nix/store/vvn2k7caxgqwddwjvb2azgqhfd00069y-ghp-import-0.5.5
wrapping `/nix/store/vvn2k7caxgqwddwjvb2azgqhfd00069y-ghp-import-0.5.5/bin/ghp-import'...
/nix/store/vvn2k7caxgqwddwjvb2azgqhfd00069y-ghp-import-0.5.5
```
