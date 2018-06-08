From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] itstool: 2.0.2 -> 2.0.4
Date: Fri, 08 Jun 2018 12:52:06 +0000
Message-ID: <41685.c395751421@nixpkgs.nixlore.dev>
In-Reply-To: <41685@nixpkgs.nixlore.dev>
References: <41685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41685#issuecomment-395751421
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41685&attempt_id=f8bc3358-1048-4bee-b11b-fdaddc5c0ddb)

Attempted: itstool

Partial log (click to expand)
```
make[2]: Leaving directory '/build/itstool-2.0.4'
make[1]: Leaving directory '/build/itstool-2.0.4'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/a9fh131v8gh47a2nzi637shy22m73wyb-itstool-2.0.4
gzipping man pages under /nix/store/a9fh131v8gh47a2nzi637shy22m73wyb-itstool-2.0.4/share/man/
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/a9fh131v8gh47a2nzi637shy22m73wyb-itstool-2.0.4/bin
patching script interpreter paths in /nix/store/a9fh131v8gh47a2nzi637shy22m73wyb-itstool-2.0.4
checking for references to /build in /nix/store/a9fh131v8gh47a2nzi637shy22m73wyb-itstool-2.0.4...
/nix/store/a9fh131v8gh47a2nzi637shy22m73wyb-itstool-2.0.4
```
