From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27Packages.youtube-dl: 2018.05.01 -> 2018.05.09
Date: Fri, 11 May 2018 01:23:14 +0000
Message-ID: <40310.c388231884@nixpkgs.nixlore.dev>
In-Reply-To: <40310@nixpkgs.nixlore.dev>
References: <40310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40310#issuecomment-388231884
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40310&attempt_id=7570c134-9c27-4196-a72e-e4263682e624)

Attempted: python27Packages.youtube-dl

Partial log (click to expand)
```
Processing ./youtube_dl-2018.5.9-py2.py3-none-any.whl
Installing collected packages: youtube-dl
Successfully installed youtube-dl-2018.5.9
/private/tmp/nix-build-youtube-dl-2018.05.09.drv-0/youtube-dl
post-installation fixup
gzipping man pages under /nix/store/7y3024l06mpi5y4fycs07c5zlrzx0hbp-youtube-dl-2018.05.09/share/man/
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/7y3024l06mpi5y4fycs07c5zlrzx0hbp-youtube-dl-2018.05.09/lib  /nix/store/7y3024l06mpi5y4fycs07c5zlrzx0hbp-youtube-dl-2018.05.09/bin
patching script interpreter paths in /nix/store/7y3024l06mpi5y4fycs07c5zlrzx0hbp-youtube-dl-2018.05.09
wrapping `/nix/store/7y3024l06mpi5y4fycs07c5zlrzx0hbp-youtube-dl-2018.05.09/bin/youtube-dl'...
```
