From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xawtv: 3.104 -> 3.105
Date: Sat, 23 Jun 2018 16:26:14 +0000
Message-ID: <42440.c399690671@nixpkgs.nixlore.dev>
In-Reply-To: <42440@nixpkgs.nixlore.dev>
References: <42440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42440#issuecomment-399690671
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42440&attempt_id=15a81e17-627e-42bd-9f19-3cfe402ff4d6)

Attempted: xawtv

Partial log (click to expand)
```
shrinking /nix/store/d0pgc474npiji8c9c53ibadnslzg71n5-xawtv-3.105/lib/xawtv/drv0-libv4l.so
shrinking /nix/store/d0pgc474npiji8c9c53ibadnslzg71n5-xawtv-3.105/lib/xawtv/flt-smooth.so
shrinking /nix/store/d0pgc474npiji8c9c53ibadnslzg71n5-xawtv-3.105/lib/xawtv/flt-invert.so
gzipping man pages under /nix/store/d0pgc474npiji8c9c53ibadnslzg71n5-xawtv-3.105/share/man/
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/d0pgc474npiji8c9c53ibadnslzg71n5-xawtv-3.105/lib  /nix/store/d0pgc474npiji8c9c53ibadnslzg71n5-xawtv-3.105/bin
patching script interpreter paths in /nix/store/d0pgc474npiji8c9c53ibadnslzg71n5-xawtv-3.105
/nix/store/d0pgc474npiji8c9c53ibadnslzg71n5-xawtv-3.105/bin/subtitles: interpreter directive changed from " /bin/bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/d0pgc474npiji8c9c53ibadnslzg71n5-xawtv-3.105...
/nix/store/d0pgc474npiji8c9c53ibadnslzg71n5-xawtv-3.105
```
