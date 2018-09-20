From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smplayer: 18.6.0 -> 18.9.0
Date: Thu, 20 Sep 2018 10:31:59 +0000
Message-ID: <46951.c423132616@nixpkgs.nixlore.dev>
In-Reply-To: <46951@nixpkgs.nixlore.dev>
References: <46951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46951#issuecomment-423132616
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46951&attempt_id=4f80c61a-9a64-4358-804d-4c340b5a8d5d)

Attempted: smplayer

Partial log (click to expand)
```
shrinking /nix/store/psri0zx3b30x9y2sjzqxyxla3yzdqkwi-smplayer-18.9.0/bin/smplayer
shrinking /nix/store/psri0zx3b30x9y2sjzqxyxla3yzdqkwi-smplayer-18.9.0/bin/simple_web_server
gzipping man pages under /nix/store/psri0zx3b30x9y2sjzqxyxla3yzdqkwi-smplayer-18.9.0/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/psri0zx3b30x9y2sjzqxyxla3yzdqkwi-smplayer-18.9.0/bin
patching script interpreter paths in /nix/store/psri0zx3b30x9y2sjzqxyxla3yzdqkwi-smplayer-18.9.0
checking for references to /build in /nix/store/psri0zx3b30x9y2sjzqxyxla3yzdqkwi-smplayer-18.9.0...
postPatchMkspecs
postPatchMkspecs
/nix/store/psri0zx3b30x9y2sjzqxyxla3yzdqkwi-smplayer-18.9.0
```
