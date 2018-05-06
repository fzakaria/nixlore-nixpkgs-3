From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] particl-core: init at 0.16.0.4
Date: Sun, 06 May 2018 18:53:28 +0000
Message-ID: <39999.c386903715@nixpkgs.nixlore.dev>
In-Reply-To: <39999@nixpkgs.nixlore.dev>
References: <39999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39999#issuecomment-386903715
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39999&attempt_id=94fa62e5-9250-463e-9883-b44b7acb2fce)

Attempted: particl-core

Partial log (click to expand)
```
shrinking /nix/store/m2rd2jkdp1g42xwclk2c1m6x04pivhwd-particl-core-0.16.0.4/bin/particld
shrinking /nix/store/m2rd2jkdp1g42xwclk2c1m6x04pivhwd-particl-core-0.16.0.4/bin/bench_particl
shrinking /nix/store/m2rd2jkdp1g42xwclk2c1m6x04pivhwd-particl-core-0.16.0.4/bin/particl-tx
shrinking /nix/store/m2rd2jkdp1g42xwclk2c1m6x04pivhwd-particl-core-0.16.0.4/lib/libparticlconsensus.so.0.0.0
gzipping man pages under /nix/store/m2rd2jkdp1g42xwclk2c1m6x04pivhwd-particl-core-0.16.0.4/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/m2rd2jkdp1g42xwclk2c1m6x04pivhwd-particl-core-0.16.0.4/lib  /nix/store/m2rd2jkdp1g42xwclk2c1m6x04pivhwd-particl-core-0.16.0.4/bin
patching script interpreter paths in /nix/store/m2rd2jkdp1g42xwclk2c1m6x04pivhwd-particl-core-0.16.0.4
checking for references to /build in /nix/store/m2rd2jkdp1g42xwclk2c1m6x04pivhwd-particl-core-0.16.0.4...
/nix/store/m2rd2jkdp1g42xwclk2c1m6x04pivhwd-particl-core-0.16.0.4
```
