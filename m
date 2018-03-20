From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua52Packages.lpeg: 0.12 -> 1.0.1
Date: Tue, 20 Mar 2018 23:26:31 +0000
Message-ID: <37501.c374791585@nixpkgs.nixlore.dev>
In-Reply-To: <37501@nixpkgs.nixlore.dev>
References: <37501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37501#issuecomment-374791585
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37501&attempt_id=3c9be1db-1be7-4341-9a92-5d873da847aa)

Attempted: lua52Packages.lpeg

Partial log (click to expand)
```
make[1]: Leaving directory '/build/lpeg-1.0.1'
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ppdrgs2spnyvj4dcvf2p90crcgbg4chb-lua5.2-lpeg-1.0.1
shrinking /nix/store/ppdrgs2spnyvj4dcvf2p90crcgbg4chb-lua5.2-lpeg-1.0.1/lib/lua/5.2/lpeg.so
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/ppdrgs2spnyvj4dcvf2p90crcgbg4chb-lua5.2-lpeg-1.0.1/lib
patching script interpreter paths in /nix/store/ppdrgs2spnyvj4dcvf2p90crcgbg4chb-lua5.2-lpeg-1.0.1
checking for references to /build in /nix/store/ppdrgs2spnyvj4dcvf2p90crcgbg4chb-lua5.2-lpeg-1.0.1...
/nix/store/ppdrgs2spnyvj4dcvf2p90crcgbg4chb-lua5.2-lpeg-1.0.1
```
