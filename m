From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] feh: 2.26 -> 2.26.1
Date: Mon, 14 May 2018 10:39:24 +0000
Message-ID: <40490.c388773432@nixpkgs.nixlore.dev>
In-Reply-To: <40490@nixpkgs.nixlore.dev>
References: <40490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40490#issuecomment-388773432
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40490&attempt_id=05c90ce0-430c-47b5-9620-1c531232c765)

Attempted: feh

Partial log (click to expand)
```
rmdir: failed to remove '/nix/store/5g0bqbi9053f6dqzayhh0765i41qix75-feh-2.26.1/share': Directory not empty
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/5g0bqbi9053f6dqzayhh0765i41qix75-feh-2.26.1/bin
patching script interpreter paths in /nix/store/5g0bqbi9053f6dqzayhh0765i41qix75-feh-2.26.1
gzipping man pages under /nix/store/xabbjmpbnzid8g3qyixrzrpwbyyxll8n-feh-2.26.1-man/share/man/
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/xabbjmpbnzid8g3qyixrzrpwbyyxll8n-feh-2.26.1-man
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/r0v4srw2gd357x3vw7xgbza5jx7wzygb-feh-2.26.1-doc
/nix/store/5g0bqbi9053f6dqzayhh0765i41qix75-feh-2.26.1
```
