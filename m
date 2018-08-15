From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.thumbor: 6.5.1 -> 6.5.2
Date: Wed, 15 Aug 2018 12:10:29 +0000
Message-ID: <45062.c413179018@nixpkgs.nixlore.dev>
In-Reply-To: <45062@nixpkgs.nixlore.dev>
References: <45062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45062#issuecomment-413179018
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45062&attempt_id=6295a93b-8ccb-4fb6-aedd-af802c141416)

Attempted: python2Packages.thumbor

The following builds were skipped because they don't evaluate on x86_64-darwin: python3Packages.thumbor

Partial log (click to expand)
```
Successfully installed thumbor-6.5.2
/private/tmp/nix-build-python2.7-thumbor-6.5.2.drv-0/thumbor-6.5.2
post-installation fixup
strip is /nix/store/251fvx4mx9q4zarbca5cciasmn66p668-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/aykmh1qapgpsq42ipqrb62f6xip86lvz-python2.7-thumbor-6.5.2/lib  /nix/store/aykmh1qapgpsq42ipqrb62f6xip86lvz-python2.7-thumbor-6.5.2/bin
patching script interpreter paths in /nix/store/aykmh1qapgpsq42ipqrb62f6xip86lvz-python2.7-thumbor-6.5.2
wrapping `/nix/store/aykmh1qapgpsq42ipqrb62f6xip86lvz-python2.7-thumbor-6.5.2/bin/thumbor-url'...
wrapping `/nix/store/aykmh1qapgpsq42ipqrb62f6xip86lvz-python2.7-thumbor-6.5.2/bin/thumbor-config'...
wrapping `/nix/store/aykmh1qapgpsq42ipqrb62f6xip86lvz-python2.7-thumbor-6.5.2/bin/thumbor'...
/nix/store/aykmh1qapgpsq42ipqrb62f6xip86lvz-python2.7-thumbor-6.5.2
```
