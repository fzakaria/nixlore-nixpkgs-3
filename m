From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] archivemount: 0.8.3 -> 0.8.7
Date: Tue, 06 Feb 2018 15:14:31 +0000
Message-ID: <34667.c363452894@nixpkgs.nixlore.dev>
In-Reply-To: <34667@nixpkgs.nixlore.dev>
References: <34667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34667#issuecomment-363452894
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34667&attempt_id=257a9191-5b56-41e6-b658-8f1f8339cc94)

Partial log (click to expand)
```
make[1]: Leaving directory '/tmp/nix-build-archivemount-0.8.7.drv-0/archivemount-0.8.7'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/m2a6qjaii7xfaw8w5kjx4dgamriayw8k-archivemount-0.8.7
shrinking /nix/store/m2a6qjaii7xfaw8w5kjx4dgamriayw8k-archivemount-0.8.7/bin/archivemount
gzipping man pages under /nix/store/m2a6qjaii7xfaw8w5kjx4dgamriayw8k-archivemount-0.8.7/share/man/
strip is /nix/store/5qj61lcvzlap87rf6blvf8p577d482bv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/m2a6qjaii7xfaw8w5kjx4dgamriayw8k-archivemount-0.8.7/bin 
patching script interpreter paths in /nix/store/m2a6qjaii7xfaw8w5kjx4dgamriayw8k-archivemount-0.8.7
checking for references to /tmp/nix-build-archivemount-0.8.7.drv-0 in /nix/store/m2a6qjaii7xfaw8w5kjx4dgamriayw8k-archivemount-0.8.7...
/nix/store/m2a6qjaii7xfaw8w5kjx4dgamriayw8k-archivemount-0.8.7
```
