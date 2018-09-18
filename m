From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rhash: 2018-02-05 -> 1.3.6
Date: Tue, 18 Sep 2018 22:15:18 +0000
Message-ID: <46869.c422575706@nixpkgs.nixlore.dev>
In-Reply-To: <46869@nixpkgs.nixlore.dev>
References: <46869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46869#issuecomment-422575706
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46869&attempt_id=a044fc17-20ce-4f3c-90a7-f0533c5b3e41)

Attempted: rhash

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/h3r22n0fkl08kpwhs3p0q8m7wylbqjs7-rhash-1.3.6
shrinking /nix/store/h3r22n0fkl08kpwhs3p0q8m7wylbqjs7-rhash-1.3.6/lib/librhash.so.0
shrinking /nix/store/h3r22n0fkl08kpwhs3p0q8m7wylbqjs7-rhash-1.3.6/bin/rhash
gzipping man pages under /nix/store/h3r22n0fkl08kpwhs3p0q8m7wylbqjs7-rhash-1.3.6/share/man/
strip is /nix/store/842p712rvbhidp5bzvd5q9dkjpxrnhid-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/h3r22n0fkl08kpwhs3p0q8m7wylbqjs7-rhash-1.3.6/lib  /nix/store/h3r22n0fkl08kpwhs3p0q8m7wylbqjs7-rhash-1.3.6/bin
patching script interpreter paths in /nix/store/h3r22n0fkl08kpwhs3p0q8m7wylbqjs7-rhash-1.3.6
checking for references to /build in /nix/store/h3r22n0fkl08kpwhs3p0q8m7wylbqjs7-rhash-1.3.6...
/nix/store/h3r22n0fkl08kpwhs3p0q8m7wylbqjs7-rhash-1.3.6
```
