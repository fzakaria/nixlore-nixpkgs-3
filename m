From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] warmux: 11.04.1 -> unstable-2017-10-20
Date: Fri, 12 Oct 2018 17:47:50 +0000
Message-ID: <48277.c429406323@nixpkgs.nixlore.dev>
In-Reply-To: <48277@nixpkgs.nixlore.dev>
References: <48277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48277#issuecomment-429406323
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48277&attempt_id=b09071ee-e64f-42fe-9b92-131e0eb36a8a)

Attempted: warmux

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/46vknmaxivkq2d1qn56mnrdh7fyjv38j-warmux-unstable-2017-10-20
shrinking /nix/store/46vknmaxivkq2d1qn56mnrdh7fyjv38j-warmux-unstable-2017-10-20/bin/warmux
shrinking /nix/store/46vknmaxivkq2d1qn56mnrdh7fyjv38j-warmux-unstable-2017-10-20/bin/warmux-list-games
gzipping man pages under /nix/store/46vknmaxivkq2d1qn56mnrdh7fyjv38j-warmux-unstable-2017-10-20/share/man/
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/46vknmaxivkq2d1qn56mnrdh7fyjv38j-warmux-unstable-2017-10-20/bin
patching script interpreter paths in /nix/store/46vknmaxivkq2d1qn56mnrdh7fyjv38j-warmux-unstable-2017-10-20
checking for references to /build in /nix/store/46vknmaxivkq2d1qn56mnrdh7fyjv38j-warmux-unstable-2017-10-20...
```
