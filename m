From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] youtube-dl: 2018.10.29 -> 2018.11.07 (release-18.09 backport)
Date: Mon, 12 Nov 2018 11:33:26 +0000
Message-ID: <50260.c437847866@nixpkgs.nixlore.dev>
In-Reply-To: <50260@nixpkgs.nixlore.dev>
References: <50260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50260#issuecomment-437847866
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50260&attempt_id=6a7e6519-9492-4a25-8412-2f296cd3cde0)

Attempted: youtube-dl

Partial log (click to expand)
```
  The script youtube-dl is installed in '/nix/store/zdgz7j5cg28y9hdbbcpi0r06176yxjrp-python3.6-youtube-dl-2018.11.07/bin' which is not on PATH.
  Consider adding this directory to PATH or, if you prefer to suppress this warning, use --no-warn-script-location.
Successfully installed youtube-dl-2018.11.7
/private/tmp/nix-build-python3.6-youtube-dl-2018.11.07.drv-0/youtube-dl
post-installation fixup
gzipping man pages under /nix/store/zdgz7j5cg28y9hdbbcpi0r06176yxjrp-python3.6-youtube-dl-2018.11.07/share/man/
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/zdgz7j5cg28y9hdbbcpi0r06176yxjrp-python3.6-youtube-dl-2018.11.07/lib  /nix/store/zdgz7j5cg28y9hdbbcpi0r06176yxjrp-python3.6-youtube-dl-2018.11.07/bin
patching script interpreter paths in /nix/store/zdgz7j5cg28y9hdbbcpi0r06176yxjrp-python3.6-youtube-dl-2018.11.07
wrapping `/nix/store/zdgz7j5cg28y9hdbbcpi0r06176yxjrp-python3.6-youtube-dl-2018.11.07/bin/youtube-dl'...
```
