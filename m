From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trufflehog: 2.0.91 -> 2.0.97
Date: Fri, 26 Oct 2018 07:51:16 +0000
Message-ID: <49133.c433319975@nixpkgs.nixlore.dev>
In-Reply-To: <49133@nixpkgs.nixlore.dev>
References: <49133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49133#issuecomment-433319975
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49133&attempt_id=356e07bc-c341-489a-b980-a4d5df2a6b89)

Attempted: trufflehog

Partial log (click to expand)
```
  The script trufflehog is installed in '/nix/store/9i6iwkjrvn31bxia3x2hwxbhki3pn86f-truffleHog-2.0.97/bin' which is not on PATH.
  Consider adding this directory to PATH or, if you prefer to suppress this warning, use --no-warn-script-location.
Successfully installed truffleHog-2.0.97
/private/tmp/nix-build-truffleHog-2.0.97.drv-0/truffleHog-2.0.97
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/9i6iwkjrvn31bxia3x2hwxbhki3pn86f-truffleHog-2.0.97/lib  /nix/store/9i6iwkjrvn31bxia3x2hwxbhki3pn86f-truffleHog-2.0.97/bin
patching script interpreter paths in /nix/store/9i6iwkjrvn31bxia3x2hwxbhki3pn86f-truffleHog-2.0.97
wrapping `/nix/store/9i6iwkjrvn31bxia3x2hwxbhki3pn86f-truffleHog-2.0.97/bin/trufflehog'...
/nix/store/9i6iwkjrvn31bxia3x2hwxbhki3pn86f-truffleHog-2.0.97
```
