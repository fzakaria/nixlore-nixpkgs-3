From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27Packages.youtube-dl: 2018.05.09 -> 2018.05.18
Date: Sun, 20 May 2018 17:35:32 +0000
Message-ID: <40823.c390498332@nixpkgs.nixlore.dev>
In-Reply-To: <40823@nixpkgs.nixlore.dev>
References: <40823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40823#issuecomment-390498332
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40823&attempt_id=eae37794-d6c5-4ac9-a4c5-aeee0f76d311)

Attempted: python27Packages.youtube-dl

Partial log (click to expand)
```
Processing ./youtube_dl-2018.5.18-py2.py3-none-any.whl
Installing collected packages: youtube-dl
Successfully installed youtube-dl-2018.5.18
/private/tmp/nix-build-youtube-dl-2018.05.18.drv-0/youtube-dl
post-installation fixup
gzipping man pages under /nix/store/zbqj0931s4ldkq6b2ihh396fglia45qy-youtube-dl-2018.05.18/share/man/
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/zbqj0931s4ldkq6b2ihh396fglia45qy-youtube-dl-2018.05.18/lib  /nix/store/zbqj0931s4ldkq6b2ihh396fglia45qy-youtube-dl-2018.05.18/bin
patching script interpreter paths in /nix/store/zbqj0931s4ldkq6b2ihh396fglia45qy-youtube-dl-2018.05.18
wrapping `/nix/store/zbqj0931s4ldkq6b2ihh396fglia45qy-youtube-dl-2018.05.18/bin/youtube-dl'...
```
