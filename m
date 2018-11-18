From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.guessit: 3.0.0 -> 3.0.3
Date: Sun, 18 Nov 2018 20:44:40 +0000
Message-ID: <50624.c439724322@nixpkgs.nixlore.dev>
In-Reply-To: <50624@nixpkgs.nixlore.dev>
References: <50624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50624#issuecomment-439724322
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50624&attempt_id=1fc74859-3124-4cdb-ae92-e106bd434f39)

Attempted: python36Packages.guessit

Partial log (click to expand)
```
  The script guessit is installed in '/nix/store/p6lanbi592qap7xvfcig4ybm2sx22m65-python3.6-guessit-3.0.3/bin' which is not on PATH.
  Consider adding this directory to PATH or, if you prefer to suppress this warning, use --no-warn-script-location.
Successfully installed guessit-3.0.3
/private/tmp/nix-build-python3.6-guessit-3.0.3.drv-0/guessit-3.0.3
/nix/store/p6lanbi592qap7xvfcig4ybm2sx22m65-python3.6-guessit-3.0.3
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/p6lanbi592qap7xvfcig4ybm2sx22m65-python3.6-guessit-3.0.3/lib  /nix/store/p6lanbi592qap7xvfcig4ybm2sx22m65-python3.6-guessit-3.0.3/bin
patching script interpreter paths in /nix/store/p6lanbi592qap7xvfcig4ybm2sx22m65-python3.6-guessit-3.0.3
wrapping `/nix/store/p6lanbi592qap7xvfcig4ybm2sx22m65-python3.6-guessit-3.0.3/bin/guessit'...
```
