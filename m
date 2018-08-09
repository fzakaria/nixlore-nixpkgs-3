From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] youtube-dl: 2018.07.10 -> 2018.08.04
Date: Thu, 09 Aug 2018 14:24:34 +0000
Message-ID: <44817.c411775955@nixpkgs.nixlore.dev>
In-Reply-To: <44817@nixpkgs.nixlore.dev>
References: <44817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44817#issuecomment-411775955
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44817&attempt_id=3dcd2eda-aae8-478e-b1ea-fa1415164a4e)

Attempted: youtube-dl

Partial log (click to expand)
```
  The script youtube-dl is installed in '/nix/store/vspml9nrczqzz4z095rxhrh4n55080mc-python3.6-youtube-dl-2018.08.04/bin' which is not on PATH.
  Consider adding this directory to PATH or, if you prefer to suppress this warning, use --no-warn-script-location.
Successfully installed youtube-dl-2018.8.4
/private/tmp/nix-build-python3.6-youtube-dl-2018.08.04.drv-0/youtube-dl
post-installation fixup
gzipping man pages under /nix/store/vspml9nrczqzz4z095rxhrh4n55080mc-python3.6-youtube-dl-2018.08.04/share/man/
strip is /nix/store/251fvx4mx9q4zarbca5cciasmn66p668-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/vspml9nrczqzz4z095rxhrh4n55080mc-python3.6-youtube-dl-2018.08.04/lib  /nix/store/vspml9nrczqzz4z095rxhrh4n55080mc-python3.6-youtube-dl-2018.08.04/bin
patching script interpreter paths in /nix/store/vspml9nrczqzz4z095rxhrh4n55080mc-python3.6-youtube-dl-2018.08.04
wrapping `/nix/store/vspml9nrczqzz4z095rxhrh4n55080mc-python3.6-youtube-dl-2018.08.04/bin/youtube-dl'...
```
