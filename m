From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spice: 0.13.3 -> 0.14.0
Date: Sat, 09 Jun 2018 07:36:02 +0000
Message-ID: <37813.c395948077@nixpkgs.nixlore.dev>
In-Reply-To: <37813@nixpkgs.nixlore.dev>
References: <37813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37813#issuecomment-395948077
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37813&attempt_id=cd745078-27fb-48a5-9a55-a1c2e6052cd8)

Attempted: spice

Partial log (click to expand)
```
make[1]: Leaving directory '/build/spice-0.14.0'
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/5xcmsiqnggr1zv3m35i2cw3kyafppfxq-spice-0.14.0
shrinking /nix/store/5xcmsiqnggr1zv3m35i2cw3kyafppfxq-spice-0.14.0/lib/libspice-server.so.1.12.4
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5xcmsiqnggr1zv3m35i2cw3kyafppfxq-spice-0.14.0/lib
patching script interpreter paths in /nix/store/5xcmsiqnggr1zv3m35i2cw3kyafppfxq-spice-0.14.0
checking for references to /build in /nix/store/5xcmsiqnggr1zv3m35i2cw3kyafppfxq-spice-0.14.0...
/nix/store/5xcmsiqnggr1zv3m35i2cw3kyafppfxq-spice-0.14.0
```
