From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] archivemount: 0.8.9 -> 0.8.12
Date: Sun, 01 Apr 2018 01:26:03 +0000
Message-ID: <38276.c377735672@nixpkgs.nixlore.dev>
In-Reply-To: <38276@nixpkgs.nixlore.dev>
References: <38276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38276#issuecomment-377735672
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38276&attempt_id=5c8264ba-4bf5-483b-b469-625dc31c421e)

Attempted: archivemount

Partial log (click to expand)
```
make[1]: Leaving directory '/build/archivemount-0.8.12'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/5vzgrm4jwh1j1ph5xv2w95rcw759brdx-archivemount-0.8.12
shrinking /nix/store/5vzgrm4jwh1j1ph5xv2w95rcw759brdx-archivemount-0.8.12/bin/archivemount
gzipping man pages under /nix/store/5vzgrm4jwh1j1ph5xv2w95rcw759brdx-archivemount-0.8.12/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/5vzgrm4jwh1j1ph5xv2w95rcw759brdx-archivemount-0.8.12/bin
patching script interpreter paths in /nix/store/5vzgrm4jwh1j1ph5xv2w95rcw759brdx-archivemount-0.8.12
checking for references to /build in /nix/store/5vzgrm4jwh1j1ph5xv2w95rcw759brdx-archivemount-0.8.12...
/nix/store/5vzgrm4jwh1j1ph5xv2w95rcw759brdx-archivemount-0.8.12
```
