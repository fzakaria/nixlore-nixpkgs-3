From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] youtube-dl: 2018.10.29 -> 2018.11.07
Date: Sat, 10 Nov 2018 03:06:18 +0000
Message-ID: <50082.c437553589@nixpkgs.nixlore.dev>
In-Reply-To: <50082@nixpkgs.nixlore.dev>
References: <50082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50082#issuecomment-437553589
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50082&attempt_id=8ebc6f40-13ad-49fb-8170-dea1272c9ca2)

Attempted: youtube-dl

Partial log (click to expand)
```
  The script youtube-dl is installed in '/nix/store/8insm1zpahl24iyy3xjmk7dhqaz5hnd8-python3.6-youtube-dl-2018.11.07/bin' which is not on PATH.
  Consider adding this directory to PATH or, if you prefer to suppress this warning, use --no-warn-script-location.
Successfully installed youtube-dl-2018.11.7
/private/tmp/nix-build-python3.6-youtube-dl-2018.11.07.drv-0/youtube-dl
post-installation fixup
gzipping man pages under /nix/store/8insm1zpahl24iyy3xjmk7dhqaz5hnd8-python3.6-youtube-dl-2018.11.07/share/man/
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/8insm1zpahl24iyy3xjmk7dhqaz5hnd8-python3.6-youtube-dl-2018.11.07/lib  /nix/store/8insm1zpahl24iyy3xjmk7dhqaz5hnd8-python3.6-youtube-dl-2018.11.07/bin
patching script interpreter paths in /nix/store/8insm1zpahl24iyy3xjmk7dhqaz5hnd8-python3.6-youtube-dl-2018.11.07
wrapping `/nix/store/8insm1zpahl24iyy3xjmk7dhqaz5hnd8-python3.6-youtube-dl-2018.11.07/bin/youtube-dl'...
```
