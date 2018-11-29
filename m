From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lit: 0.6.0 -> 0.7.0
Date: Thu, 29 Nov 2018 15:00:48 +0000
Message-ID: <51231.c442864514@nixpkgs.nixlore.dev>
In-Reply-To: <51231@nixpkgs.nixlore.dev>
References: <51231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51231#issuecomment-442864514
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51231&attempt_id=04a26dcf-0252-49fa-b424-31ef07a19a37)

Attempted: lit

Partial log (click to expand)
```
  The script lit is installed in '/nix/store/rf2cd8vxp0197a95zclx6k2hdva8aag9-lit-0.7.0/bin' which is not on PATH.
  Consider adding this directory to PATH or, if you prefer to suppress this warning, use --no-warn-script-location.
Successfully installed lit-0.7.0
/private/tmp/nix-build-lit-0.7.0.drv-0/lit-0.7.0
post-installation fixup
strip is /nix/store/mvpvjar6m4jpjcz48715w2pax53djv6g-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/rf2cd8vxp0197a95zclx6k2hdva8aag9-lit-0.7.0/lib  /nix/store/rf2cd8vxp0197a95zclx6k2hdva8aag9-lit-0.7.0/bin
patching script interpreter paths in /nix/store/rf2cd8vxp0197a95zclx6k2hdva8aag9-lit-0.7.0
wrapping `/nix/store/rf2cd8vxp0197a95zclx6k2hdva8aag9-lit-0.7.0/bin/lit'...
/nix/store/rf2cd8vxp0197a95zclx6k2hdva8aag9-lit-0.7.0
```
