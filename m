From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] youtube-dl: 2018.09.18 -> 2018.09.26
Date: Tue, 02 Oct 2018 10:29:17 +0000
Message-ID: <47653.c426225518@nixpkgs.nixlore.dev>
In-Reply-To: <47653@nixpkgs.nixlore.dev>
References: <47653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47653#issuecomment-426225518
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47653&attempt_id=f0e4161b-3c9a-4f32-92f3-6fa4757c63a0)

Attempted: youtube-dl

Partial log (click to expand)
```
  The script youtube-dl is installed in '/nix/store/g9ny8j2fpgls91pws7jxpyp4yvhwj5a8-python3.6-youtube-dl-2018.09.26/bin' which is not on PATH.
  Consider adding this directory to PATH or, if you prefer to suppress this warning, use --no-warn-script-location.
Successfully installed youtube-dl-2018.9.26
/private/tmp/nix-build-python3.6-youtube-dl-2018.09.26.drv-0/youtube-dl
post-installation fixup
gzipping man pages under /nix/store/g9ny8j2fpgls91pws7jxpyp4yvhwj5a8-python3.6-youtube-dl-2018.09.26/share/man/
strip is /nix/store/4w56qihlrddav67p7d1vy5qkyayaqw11-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/g9ny8j2fpgls91pws7jxpyp4yvhwj5a8-python3.6-youtube-dl-2018.09.26/lib  /nix/store/g9ny8j2fpgls91pws7jxpyp4yvhwj5a8-python3.6-youtube-dl-2018.09.26/bin
patching script interpreter paths in /nix/store/g9ny8j2fpgls91pws7jxpyp4yvhwj5a8-python3.6-youtube-dl-2018.09.26
wrapping `/nix/store/g9ny8j2fpgls91pws7jxpyp4yvhwj5a8-python3.6-youtube-dl-2018.09.26/bin/youtube-dl'...
```
