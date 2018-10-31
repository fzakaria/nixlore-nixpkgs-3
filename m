From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] youtube-dl: backports
Date: Wed, 31 Oct 2018 13:56:29 +0000
Message-ID: <49523.c434696293@nixpkgs.nixlore.dev>
In-Reply-To: <49523@nixpkgs.nixlore.dev>
References: <49523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49523#issuecomment-434696293
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49523&attempt_id=3b7f09a0-f408-46f9-a67b-5f0ef1c2eac1)

Attempted: youtube-dl

Partial log (click to expand)
```
  The script youtube-dl is installed in '/nix/store/qxm8mmg933h52vaiyfba30iy1xsk4x7n-python3.6-youtube-dl-2018.10.29/bin' which is not on PATH.
  Consider adding this directory to PATH or, if you prefer to suppress this warning, use --no-warn-script-location.
Successfully installed youtube-dl-2018.10.29
/private/tmp/nix-build-python3.6-youtube-dl-2018.10.29.drv-0/youtube-dl
post-installation fixup
gzipping man pages under /nix/store/qxm8mmg933h52vaiyfba30iy1xsk4x7n-python3.6-youtube-dl-2018.10.29/share/man/
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/qxm8mmg933h52vaiyfba30iy1xsk4x7n-python3.6-youtube-dl-2018.10.29/lib  /nix/store/qxm8mmg933h52vaiyfba30iy1xsk4x7n-python3.6-youtube-dl-2018.10.29/bin
patching script interpreter paths in /nix/store/qxm8mmg933h52vaiyfba30iy1xsk4x7n-python3.6-youtube-dl-2018.10.29
wrapping `/nix/store/qxm8mmg933h52vaiyfba30iy1xsk4x7n-python3.6-youtube-dl-2018.10.29/bin/youtube-dl'...
```
