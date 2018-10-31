From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] youtube-dl: 2018.10.05 -> 2018.10.29
Date: Wed, 31 Oct 2018 13:56:05 +0000
Message-ID: <49522.c434696146@nixpkgs.nixlore.dev>
In-Reply-To: <49522@nixpkgs.nixlore.dev>
References: <49522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49522#issuecomment-434696146
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49522&attempt_id=dbc879dc-0139-4dc2-81d2-41eca189d0ef)

Attempted: youtube-dl

Partial log (click to expand)
```
  The script youtube-dl is installed in '/nix/store/ydizhq8cjpcxxwsnws4gb03zxa1kr6sv-python3.6-youtube-dl-2018.10.29/bin' which is not on PATH.
  Consider adding this directory to PATH or, if you prefer to suppress this warning, use --no-warn-script-location.
Successfully installed youtube-dl-2018.10.29
/private/tmp/nix-build-python3.6-youtube-dl-2018.10.29.drv-0/youtube-dl
post-installation fixup
gzipping man pages under /nix/store/ydizhq8cjpcxxwsnws4gb03zxa1kr6sv-python3.6-youtube-dl-2018.10.29/share/man/
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/ydizhq8cjpcxxwsnws4gb03zxa1kr6sv-python3.6-youtube-dl-2018.10.29/lib  /nix/store/ydizhq8cjpcxxwsnws4gb03zxa1kr6sv-python3.6-youtube-dl-2018.10.29/bin
patching script interpreter paths in /nix/store/ydizhq8cjpcxxwsnws4gb03zxa1kr6sv-python3.6-youtube-dl-2018.10.29
wrapping `/nix/store/ydizhq8cjpcxxwsnws4gb03zxa1kr6sv-python3.6-youtube-dl-2018.10.29/bin/youtube-dl'...
```
