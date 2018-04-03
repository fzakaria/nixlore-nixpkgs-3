From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cryptsetup: 1.7.5 -> 2.0.2
Date: Tue, 03 Apr 2018 11:48:13 +0000
Message-ID: <38382.c378222348@nixpkgs.nixlore.dev>
In-Reply-To: <38382@nixpkgs.nixlore.dev>
References: <38382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38382#issuecomment-378222348
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38382&attempt_id=1954b14f-47f4-4d01-89b9-85b45f85f6b1)

Attempted: cryptsetup

Partial log (click to expand)
```
shrinking /nix/store/xkf0pkhypx92mf28qlj38x2c5zmlh6vz-cryptsetup-2.0.2/sbin/integritysetup
shrinking /nix/store/xkf0pkhypx92mf28qlj38x2c5zmlh6vz-cryptsetup-2.0.2/sbin/cryptsetup
shrinking /nix/store/xkf0pkhypx92mf28qlj38x2c5zmlh6vz-cryptsetup-2.0.2/sbin/cryptsetup-reencrypt
gzipping man pages under /nix/store/xkf0pkhypx92mf28qlj38x2c5zmlh6vz-cryptsetup-2.0.2/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/xkf0pkhypx92mf28qlj38x2c5zmlh6vz-cryptsetup-2.0.2/lib  /nix/store/xkf0pkhypx92mf28qlj38x2c5zmlh6vz-cryptsetup-2.0.2/sbin
patching script interpreter paths in /nix/store/xkf0pkhypx92mf28qlj38x2c5zmlh6vz-cryptsetup-2.0.2
checking for references to /tmp/nix-build-cryptsetup-2.0.2.drv-0 in /nix/store/xkf0pkhypx92mf28qlj38x2c5zmlh6vz-cryptsetup-2.0.2...
moving /nix/store/xkf0pkhypx92mf28qlj38x2c5zmlh6vz-cryptsetup-2.0.2/sbin/* to /nix/store/xkf0pkhypx92mf28qlj38x2c5zmlh6vz-cryptsetup-2.0.2/bin
/nix/store/xkf0pkhypx92mf28qlj38x2c5zmlh6vz-cryptsetup-2.0.2
```
