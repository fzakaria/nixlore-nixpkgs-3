From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncview: init at 2.1.8
Date: Thu, 09 Aug 2018 06:19:16 +0000
Message-ID: <44778.c411649448@nixpkgs.nixlore.dev>
In-Reply-To: <44778@nixpkgs.nixlore.dev>
References: <44778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44778#issuecomment-411649448
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44778&attempt_id=f4d9ba89-db74-41af-b3fc-4e47436da8c7)

Attempted: ncview

Partial log (click to expand)
```
make[2]: Leaving directory '/build/ncview-2.1.8'
make[1]: Leaving directory '/build/ncview-2.1.8'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/s6vx4ll6za99z8kan39r8jb7ml6j04qw-ncview-2.1.8
shrinking /nix/store/s6vx4ll6za99z8kan39r8jb7ml6j04qw-ncview-2.1.8/bin/ncview
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/s6vx4ll6za99z8kan39r8jb7ml6j04qw-ncview-2.1.8/bin
patching script interpreter paths in /nix/store/s6vx4ll6za99z8kan39r8jb7ml6j04qw-ncview-2.1.8
checking for references to /build in /nix/store/s6vx4ll6za99z8kan39r8jb7ml6j04qw-ncview-2.1.8...
/nix/store/s6vx4ll6za99z8kan39r8jb7ml6j04qw-ncview-2.1.8
```
