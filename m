From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinyemu: init at 2018-09-23
Date: Mon, 08 Oct 2018 17:42:15 +0000
Message-ID: <47960.c427920605@nixpkgs.nixlore.dev>
In-Reply-To: <47960@nixpkgs.nixlore.dev>
References: <47960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47960#issuecomment-427920605
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47960&attempt_id=fb5ca863-6e67-462b-8589-5d0bd35464c5)

Attempted: tinyemu

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/jcpwxgdzcqai6x5fnh7z8bjz1sads3yf-tinyemu-2018-09-23
shrinking /nix/store/jcpwxgdzcqai6x5fnh7z8bjz1sads3yf-tinyemu-2018-09-23/bin/temu
shrinking /nix/store/jcpwxgdzcqai6x5fnh7z8bjz1sads3yf-tinyemu-2018-09-23/bin/splitimg
shrinking /nix/store/jcpwxgdzcqai6x5fnh7z8bjz1sads3yf-tinyemu-2018-09-23/bin/build_filelist
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jcpwxgdzcqai6x5fnh7z8bjz1sads3yf-tinyemu-2018-09-23/bin
patching script interpreter paths in /nix/store/jcpwxgdzcqai6x5fnh7z8bjz1sads3yf-tinyemu-2018-09-23
checking for references to /build in /nix/store/jcpwxgdzcqai6x5fnh7z8bjz1sads3yf-tinyemu-2018-09-23...
/nix/store/jcpwxgdzcqai6x5fnh7z8bjz1sads3yf-tinyemu-2018-09-23
```
