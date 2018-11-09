From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.pyfiglet: 0.7.5 -> 0.7.6
Date: Fri, 09 Nov 2018 05:40:33 +0000
Message-ID: <49985.c437256374@nixpkgs.nixlore.dev>
In-Reply-To: <49985@nixpkgs.nixlore.dev>
References: <49985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49985#issuecomment-437256374
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49985&attempt_id=8709dd0f-d7d3-4ae8-a097-16653f2fa5a5)

Attempted: python36Packages.pyfiglet

Partial log (click to expand)
```
Installing collected packages: pyfiglet
  The script pyfiglet is installed in '/nix/store/jvwcr4m48dbd7k9wblq6g46nr39j2s8g-python3.6-pyfiglet-0.7.6/bin' which is not on PATH.
  Consider adding this directory to PATH or, if you prefer to suppress this warning, use --no-warn-script-location.
Successfully installed pyfiglet-0.7.6
/private/tmp/nix-build-python3.6-pyfiglet-0.7.6.drv-0/pyfiglet-0.7.6
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/jvwcr4m48dbd7k9wblq6g46nr39j2s8g-python3.6-pyfiglet-0.7.6/lib  /nix/store/jvwcr4m48dbd7k9wblq6g46nr39j2s8g-python3.6-pyfiglet-0.7.6/bin
patching script interpreter paths in /nix/store/jvwcr4m48dbd7k9wblq6g46nr39j2s8g-python3.6-pyfiglet-0.7.6
wrapping `/nix/store/jvwcr4m48dbd7k9wblq6g46nr39j2s8g-python3.6-pyfiglet-0.7.6/bin/pyfiglet'...
```
