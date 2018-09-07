From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] youtube-dl: 2018.08.28 -> 2018.09.01, fix youtube download
Date: Fri, 07 Sep 2018 19:20:56 +0000
Message-ID: <46332.c419539813@nixpkgs.nixlore.dev>
In-Reply-To: <46332@nixpkgs.nixlore.dev>
References: <46332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46332#issuecomment-419539813
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46332&attempt_id=d4a6551a-d9cf-433a-992e-9e7f62a15c36)

Attempted: youtube-dl

Partial log (click to expand)
```
  The script youtube-dl is installed in '/nix/store/p06hsz0cmli7091l3xcbvcix525qrbbb-python3.6-youtube-dl-2018.09.01/bin' which is not on PATH.
  Consider adding this directory to PATH or, if you prefer to suppress this warning, use --no-warn-script-location.
Successfully installed youtube-dl-2018.9.1
/private/tmp/nix-build-python3.6-youtube-dl-2018.09.01.drv-0/youtube-dl
post-installation fixup
gzipping man pages under /nix/store/p06hsz0cmli7091l3xcbvcix525qrbbb-python3.6-youtube-dl-2018.09.01/share/man/
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/p06hsz0cmli7091l3xcbvcix525qrbbb-python3.6-youtube-dl-2018.09.01/lib  /nix/store/p06hsz0cmli7091l3xcbvcix525qrbbb-python3.6-youtube-dl-2018.09.01/bin
patching script interpreter paths in /nix/store/p06hsz0cmli7091l3xcbvcix525qrbbb-python3.6-youtube-dl-2018.09.01
wrapping `/nix/store/p06hsz0cmli7091l3xcbvcix525qrbbb-python3.6-youtube-dl-2018.09.01/bin/youtube-dl'...
```
