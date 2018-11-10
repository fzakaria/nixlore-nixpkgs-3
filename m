From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] httpie: 0.9.9 -> 1.0.0
Date: Sat, 10 Nov 2018 00:26:32 +0000
Message-ID: <50091.c437536244@nixpkgs.nixlore.dev>
In-Reply-To: <50091@nixpkgs.nixlore.dev>
References: <50091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50091#issuecomment-437536244
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50091&attempt_id=a434a4bf-0685-45a6-a9e5-a1368a4d6df0)

Attempted: httpie

Partial log (click to expand)
```
  The script http is installed in '/nix/store/2mhl4mmvy896yk84mmlrmj9cjj51n83b-httpie-1.0.0/bin' which is not on PATH.
  Consider adding this directory to PATH or, if you prefer to suppress this warning, use --no-warn-script-location.
Successfully installed httpie-1.0.0
/private/tmp/nix-build-httpie-1.0.0.drv-0/httpie-1.0.0
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/2mhl4mmvy896yk84mmlrmj9cjj51n83b-httpie-1.0.0/lib  /nix/store/2mhl4mmvy896yk84mmlrmj9cjj51n83b-httpie-1.0.0/bin
patching script interpreter paths in /nix/store/2mhl4mmvy896yk84mmlrmj9cjj51n83b-httpie-1.0.0
wrapping `/nix/store/2mhl4mmvy896yk84mmlrmj9cjj51n83b-httpie-1.0.0/bin/http'...
/nix/store/2mhl4mmvy896yk84mmlrmj9cjj51n83b-httpie-1.0.0
```
