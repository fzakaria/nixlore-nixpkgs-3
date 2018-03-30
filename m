From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27Packages.youtube-dl: 2018.03.14 -> 2018.03.26.1
Date: Fri, 30 Mar 2018 16:43:49 +0000
Message-ID: <38125.c377566662@nixpkgs.nixlore.dev>
In-Reply-To: <38125@nixpkgs.nixlore.dev>
References: <38125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38125#issuecomment-377566662
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38125&attempt_id=c3a8cc22-6c13-4d8c-9b33-d5c1dd6e0c58)

Attempted: python27Packages.youtube-dl

Partial log (click to expand)
```
Processing ./youtube_dl-2018.3.26.1-py2.py3-none-any.whl
Installing collected packages: youtube-dl
Successfully installed youtube-dl-2018.3.26.1
/private/tmp/nix-build-youtube-dl-2018.03.26.1.drv-0/youtube-dl
post-installation fixup
gzipping man pages under /nix/store/zj2k9lrwvahba4j8hv9n87qq1wxms5lf-youtube-dl-2018.03.26.1/share/man/
strip is /nix/store/0fzpxnsanc02i4jsb1yhchjp4p62b2n3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/zj2k9lrwvahba4j8hv9n87qq1wxms5lf-youtube-dl-2018.03.26.1/lib  /nix/store/zj2k9lrwvahba4j8hv9n87qq1wxms5lf-youtube-dl-2018.03.26.1/bin
patching script interpreter paths in /nix/store/zj2k9lrwvahba4j8hv9n87qq1wxms5lf-youtube-dl-2018.03.26.1
wrapping `/nix/store/zj2k9lrwvahba4j8hv9n87qq1wxms5lf-youtube-dl-2018.03.26.1/bin/youtube-dl'...
```
