From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xawtv: 3.104 -> 3.105
Date: Tue, 03 Jul 2018 20:00:30 +0000
Message-ID: <42935.c402275706@nixpkgs.nixlore.dev>
In-Reply-To: <42935@nixpkgs.nixlore.dev>
References: <42935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42935#issuecomment-402275706
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42935&attempt_id=25dc8e6e-e716-41e6-8fc0-2003102d53f2)

Attempted: xawtv

Partial log (click to expand)
```
shrinking /nix/store/62bn7ijkcka4qv5q6vwlbvc1cjwsg7qq-xawtv-3.105/lib/xawtv/cubic.so
shrinking /nix/store/62bn7ijkcka4qv5q6vwlbvc1cjwsg7qq-xawtv-3.105/lib/xawtv/linear-blend.so
shrinking /nix/store/62bn7ijkcka4qv5q6vwlbvc1cjwsg7qq-xawtv-3.105/lib/xawtv/linedoubler.so
gzipping man pages under /nix/store/62bn7ijkcka4qv5q6vwlbvc1cjwsg7qq-xawtv-3.105/share/man/
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/62bn7ijkcka4qv5q6vwlbvc1cjwsg7qq-xawtv-3.105/lib  /nix/store/62bn7ijkcka4qv5q6vwlbvc1cjwsg7qq-xawtv-3.105/bin
patching script interpreter paths in /nix/store/62bn7ijkcka4qv5q6vwlbvc1cjwsg7qq-xawtv-3.105
/nix/store/62bn7ijkcka4qv5q6vwlbvc1cjwsg7qq-xawtv-3.105/bin/subtitles: interpreter directive changed from " /bin/bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/62bn7ijkcka4qv5q6vwlbvc1cjwsg7qq-xawtv-3.105...
/nix/store/62bn7ijkcka4qv5q6vwlbvc1cjwsg7qq-xawtv-3.105
```
