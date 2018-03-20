From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg.libXfixes: 5.0.2 -> 5.0.3
Date: Tue, 20 Mar 2018 20:55:37 +0000
Message-ID: <37488.c374753358@nixpkgs.nixlore.dev>
In-Reply-To: <37488@nixpkgs.nixlore.dev>
References: <37488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37488#issuecomment-374753358
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37488&attempt_id=ec2bd4ba-0908-497b-a2e7-fe3cd3ff5b4c)

Attempted: xorg.libXfixes

Partial log (click to expand)
```
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/g5hcg35wmg25sgfjp7mvi4cx3shldbxd-libXfixes-5.0.3/lib
patching script interpreter paths in /nix/store/g5hcg35wmg25sgfjp7mvi4cx3shldbxd-libXfixes-5.0.3
checking for references to /build in /nix/store/g5hcg35wmg25sgfjp7mvi4cx3shldbxd-libXfixes-5.0.3...
shrinking RPATHs of ELF executables and libraries in /nix/store/6j06d9b1ivbmvmj2c5y2avrlx927sd4n-libXfixes-5.0.3-dev
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/6j06d9b1ivbmvmj2c5y2avrlx927sd4n-libXfixes-5.0.3-dev/lib
patching script interpreter paths in /nix/store/6j06d9b1ivbmvmj2c5y2avrlx927sd4n-libXfixes-5.0.3-dev
checking for references to /build in /nix/store/6j06d9b1ivbmvmj2c5y2avrlx927sd4n-libXfixes-5.0.3-dev...
/nix/store/g5hcg35wmg25sgfjp7mvi4cx3shldbxd-libXfixes-5.0.3
```
