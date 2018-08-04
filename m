From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg{,-full}: 3.4.3 -> 3.4.4 (18.03 backport)
Date: Sat, 04 Aug 2018 10:30:59 +0000
Message-ID: <44448.c410440200@nixpkgs.nixlore.dev>
In-Reply-To: <44448@nixpkgs.nixlore.dev>
References: <44448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44448#issuecomment-410440200
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44448&attempt_id=1dc1436a-6dd5-4e44-957c-9e4abeff398f)

Attempted: ffmpeg

Partial log (click to expand)
```
gzipping man pages under /nix/store/p1alrm9bp2a4bq44fd07mk9j40i30jkf-ffmpeg-3.4.4-man/share/man/
strip is /nix/store/hy39vplmzpwckvzxgyhr54dwz0mnfv2p-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/p1alrm9bp2a4bq44fd07mk9j40i30jkf-ffmpeg-3.4.4-man
checking for references to /build in /nix/store/p1alrm9bp2a4bq44fd07mk9j40i30jkf-ffmpeg-3.4.4-man...
strip is /nix/store/hy39vplmzpwckvzxgyhr54dwz0mnfv2p-binutils-2.28.1/bin/strip
Moving /nix/store/4vh9hbzl9r9xw3bnj5fnh4s61r2qdx3g-ffmpeg-3.4.4/bin to /nix/store/raj0v6mmca1iyq7d829hc84fpra3m26h-ffmpeg-3.4.4-bin/bin
rmdir: failed to remove '/nix/store/4vh9hbzl9r9xw3bnj5fnh4s61r2qdx3g-ffmpeg-3.4.4': Directory not empty
Moving /nix/store/4vh9hbzl9r9xw3bnj5fnh4s61r2qdx3g-ffmpeg-3.4.4/share/ffmpeg/examples to /nix/store/h16s1hk4kj7kqrzwfa72fg6iyw3x6x83-ffmpeg-3.4.4-doc/share/ffmpeg/examples
rmdir: failed to remove '/nix/store/4vh9hbzl9r9xw3bnj5fnh4s61r2qdx3g-ffmpeg-3.4.4/share/ffmpeg': Directory not empty
/nix/store/raj0v6mmca1iyq7d829hc84fpra3m26h-ffmpeg-3.4.4-bin
```
