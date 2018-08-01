From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: 3.4.3 -> 3.4.4 (bugfix)
Date: Wed, 01 Aug 2018 13:04:08 +0000
Message-ID: <44267.c409567247@nixpkgs.nixlore.dev>
In-Reply-To: <44267@nixpkgs.nixlore.dev>
References: <44267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44267#issuecomment-409567247
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44267&attempt_id=bde89a3f-f101-45fa-aadb-92729ad611df)

Attempted: ffmpeg

Partial log (click to expand)
```
gzipping man pages under /nix/store/vlrn8jg0nm5fvmanngpds3gqdlh0d1ka-ffmpeg-3.4.4-man/share/man/
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/vlrn8jg0nm5fvmanngpds3gqdlh0d1ka-ffmpeg-3.4.4-man
checking for references to /build in /nix/store/vlrn8jg0nm5fvmanngpds3gqdlh0d1ka-ffmpeg-3.4.4-man...
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
Moving /nix/store/6a37x08y7f7hmwzmr83q8fpbm6286yla-ffmpeg-3.4.4/bin to /nix/store/nrxhrzwlq41rc6ra580fh76xsy9szkzs-ffmpeg-3.4.4-bin/bin
rmdir: failed to remove '/nix/store/6a37x08y7f7hmwzmr83q8fpbm6286yla-ffmpeg-3.4.4': Directory not empty
Moving /nix/store/6a37x08y7f7hmwzmr83q8fpbm6286yla-ffmpeg-3.4.4/share/ffmpeg/examples to /nix/store/n997hrp7mby1xma84bnf5nbxx36ay844-ffmpeg-3.4.4-doc/share/ffmpeg/examples
rmdir: failed to remove '/nix/store/6a37x08y7f7hmwzmr83q8fpbm6286yla-ffmpeg-3.4.4/share/ffmpeg': Directory not empty
/nix/store/nrxhrzwlq41rc6ra580fh76xsy9szkzs-ffmpeg-3.4.4-bin
```
