From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.trueskill: init at 0.4.5
Date: Thu, 01 Nov 2018 09:56:15 +0000
Message-ID: <49342.c434990491@nixpkgs.nixlore.dev>
In-Reply-To: <49342@nixpkgs.nixlore.dev>
References: <49342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49342#issuecomment-434990491
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49342&attempt_id=eed5750c-26a6-422c-91e4-cd3472a5607e)

Attempted: python2.pkgs.trueskill, python3.pkgs.trueskill

Partial log (click to expand)
```
Successfully installed trueskill-0.4.5
/build/trueskill-0.4.5
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/krs9jm6nx8klydrgiqrlhr5b6xabp779-python3.6-trueskill-0.4.5
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/krs9jm6nx8klydrgiqrlhr5b6xabp779-python3.6-trueskill-0.4.5/lib
patching script interpreter paths in /nix/store/krs9jm6nx8klydrgiqrlhr5b6xabp779-python3.6-trueskill-0.4.5
checking for references to /build in /nix/store/krs9jm6nx8klydrgiqrlhr5b6xabp779-python3.6-trueskill-0.4.5...
/nix/store/flm6fc80by3iikr89gpp7jkhasr4w4vr-python2.7-trueskill-0.4.5
/nix/store/krs9jm6nx8klydrgiqrlhr5b6xabp779-python3.6-trueskill-0.4.5
```
