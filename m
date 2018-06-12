From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diffoscope: 91 -> 95
Date: Tue, 12 Jun 2018 00:07:48 +0000
Message-ID: <41870.c396424552@nixpkgs.nixlore.dev>
In-Reply-To: <41870@nixpkgs.nixlore.dev>
References: <41870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41870#issuecomment-396424552
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41870&attempt_id=ecff296b-4397-49cf-a913-bbf46e1fb8e7)

Attempted: diffoscope

Partial log (click to expand)
```
make: Leaving directory '/build/diffoscope/doc'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/d1qlqlzah47b0ryfwq2ngzc8cxm5cgs0-diffoscope-95
gzipping man pages under /nix/store/d1qlqlzah47b0ryfwq2ngzc8cxm5cgs0-diffoscope-95/share/man/
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/d1qlqlzah47b0ryfwq2ngzc8cxm5cgs0-diffoscope-95/lib  /nix/store/d1qlqlzah47b0ryfwq2ngzc8cxm5cgs0-diffoscope-95/bin
patching script interpreter paths in /nix/store/d1qlqlzah47b0ryfwq2ngzc8cxm5cgs0-diffoscope-95
checking for references to /build in /nix/store/d1qlqlzah47b0ryfwq2ngzc8cxm5cgs0-diffoscope-95...
wrapping `/nix/store/d1qlqlzah47b0ryfwq2ngzc8cxm5cgs0-diffoscope-95/bin/diffoscope'...
/nix/store/d1qlqlzah47b0ryfwq2ngzc8cxm5cgs0-diffoscope-95
```
