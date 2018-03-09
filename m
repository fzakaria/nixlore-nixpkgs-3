From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pigz: 2.3.4 -> 2.4
Date: Fri, 09 Mar 2018 16:57:43 +0000
Message-ID: <36668.c371872982@nixpkgs.nixlore.dev>
In-Reply-To: <36668@nixpkgs.nixlore.dev>
References: <36668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36668#issuecomment-371872982
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36668&attempt_id=1c7bbb93-d246-4b7d-9c71-9ada114d5067)

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/p20skaazrlc898dm40i51hz0bh6lci20-pigz-2.4
shrinking /nix/store/p20skaazrlc898dm40i51hz0bh6lci20-pigz-2.4/bin/pigz
gzipping man pages under /nix/store/p20skaazrlc898dm40i51hz0bh6lci20-pigz-2.4/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/p20skaazrlc898dm40i51hz0bh6lci20-pigz-2.4/bin
patching script interpreter paths in /nix/store/p20skaazrlc898dm40i51hz0bh6lci20-pigz-2.4
checking for references to /build in /nix/store/p20skaazrlc898dm40i51hz0bh6lci20-pigz-2.4...
/nix/store/p20skaazrlc898dm40i51hz0bh6lci20-pigz-2.4
```
