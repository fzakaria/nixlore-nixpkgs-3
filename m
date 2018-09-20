From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smplayer: 18.6.0 -> 18.9.0
Date: Thu, 20 Sep 2018 10:56:10 +0000
Message-ID: <46951.c423139737@nixpkgs.nixlore.dev>
In-Reply-To: <46951@nixpkgs.nixlore.dev>
References: <46951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46951#issuecomment-423139737
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46951&attempt_id=35103047-f1ca-4f9a-9798-20439e60b3bd)

Attempted: smplayer

Partial log (click to expand)
```
shrinking /nix/store/siy960c7xmlg2d1kxfh4zvqhwn8y6zy3-smplayer-18.9.0/bin/simple_web_server
shrinking /nix/store/siy960c7xmlg2d1kxfh4zvqhwn8y6zy3-smplayer-18.9.0/bin/smplayer
gzipping man pages under /nix/store/siy960c7xmlg2d1kxfh4zvqhwn8y6zy3-smplayer-18.9.0/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/siy960c7xmlg2d1kxfh4zvqhwn8y6zy3-smplayer-18.9.0/bin
patching script interpreter paths in /nix/store/siy960c7xmlg2d1kxfh4zvqhwn8y6zy3-smplayer-18.9.0
checking for references to /build in /nix/store/siy960c7xmlg2d1kxfh4zvqhwn8y6zy3-smplayer-18.9.0...
postPatchMkspecs
postPatchMkspecs
/nix/store/siy960c7xmlg2d1kxfh4zvqhwn8y6zy3-smplayer-18.9.0
```
