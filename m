From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27Packages.youtube-dl: 2018.03.26.1 -> 2018.04.16
Date: Fri, 20 Apr 2018 05:02:34 +0000
Message-ID: <39184.c382977193@nixpkgs.nixlore.dev>
In-Reply-To: <39184@nixpkgs.nixlore.dev>
References: <39184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39184#issuecomment-382977193
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39184&attempt_id=72a1dbaf-c37a-4a53-a94d-79af79f699d7)

Attempted: python27Packages.youtube-dl

Partial log (click to expand)
```
Processing ./youtube_dl-2018.4.16-py2.py3-none-any.whl
Installing collected packages: youtube-dl
Successfully installed youtube-dl-2018.4.16
/private/tmp/nix-build-youtube-dl-2018.04.16.drv-0/youtube-dl
post-installation fixup
gzipping man pages under /nix/store/qmimnm6rrxaw010js6fscc6sixd60xj3-youtube-dl-2018.04.16/share/man/
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/qmimnm6rrxaw010js6fscc6sixd60xj3-youtube-dl-2018.04.16/lib  /nix/store/qmimnm6rrxaw010js6fscc6sixd60xj3-youtube-dl-2018.04.16/bin
patching script interpreter paths in /nix/store/qmimnm6rrxaw010js6fscc6sixd60xj3-youtube-dl-2018.04.16
wrapping `/nix/store/qmimnm6rrxaw010js6fscc6sixd60xj3-youtube-dl-2018.04.16/bin/youtube-dl'...
```
