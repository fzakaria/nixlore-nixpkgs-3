From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.pylama: 7.5.5 -> 7.6.5
Date: Wed, 24 Oct 2018 08:11:39 +0000
Message-ID: <48971.c432556732@nixpkgs.nixlore.dev>
In-Reply-To: <48971@nixpkgs.nixlore.dev>
References: <48971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48971#issuecomment-432556732
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48971&attempt_id=5c2af7de-c7ff-44b4-9452-f2e95fbda0d6)

Attempted: python36Packages.pylama

Partial log (click to expand)
```
  The script pylama is installed in '/nix/store/xk57w66ddms13g0zjd6a1ri1hf22761r-python3.6-pylama-7.6.5/bin' which is not on PATH.
  Consider adding this directory to PATH or, if you prefer to suppress this warning, use --no-warn-script-location.
Successfully installed pylama-7.6.5
/private/tmp/nix-build-python3.6-pylama-7.6.5.drv-0/pylama-7.6.5
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/xk57w66ddms13g0zjd6a1ri1hf22761r-python3.6-pylama-7.6.5/lib  /nix/store/xk57w66ddms13g0zjd6a1ri1hf22761r-python3.6-pylama-7.6.5/bin
patching script interpreter paths in /nix/store/xk57w66ddms13g0zjd6a1ri1hf22761r-python3.6-pylama-7.6.5
wrapping `/nix/store/xk57w66ddms13g0zjd6a1ri1hf22761r-python3.6-pylama-7.6.5/bin/pylama'...
/nix/store/xk57w66ddms13g0zjd6a1ri1hf22761r-python3.6-pylama-7.6.5
```
