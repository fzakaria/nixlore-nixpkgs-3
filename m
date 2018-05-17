From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libu2f-host: 1.1.5 -> 1.1.6
Date: Thu, 17 May 2018 11:57:37 +0000
Message-ID: <40662.c389841456@nixpkgs.nixlore.dev>
In-Reply-To: <40662@nixpkgs.nixlore.dev>
References: <40662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40662#issuecomment-389841456
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40662&attempt_id=e07de85b-facb-4c8e-b319-85267b25991b)

Attempted: libu2f-host

Partial log (click to expand)
```
rmdir: failed to remove '/nix/store/1zp3lxjqbh9nahrjs2rmdph4fickyhw6-libu2f-host-1.1.6/share': Directory not empty
shrinking RPATHs of ELF executables and libraries in /nix/store/1zp3lxjqbh9nahrjs2rmdph4fickyhw6-libu2f-host-1.1.6
shrinking /nix/store/1zp3lxjqbh9nahrjs2rmdph4fickyhw6-libu2f-host-1.1.6/bin/u2f-host
shrinking /nix/store/1zp3lxjqbh9nahrjs2rmdph4fickyhw6-libu2f-host-1.1.6/lib/libu2f-host.so.0.1.6
gzipping man pages under /nix/store/1zp3lxjqbh9nahrjs2rmdph4fickyhw6-libu2f-host-1.1.6/share/man/
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1zp3lxjqbh9nahrjs2rmdph4fickyhw6-libu2f-host-1.1.6/lib  /nix/store/1zp3lxjqbh9nahrjs2rmdph4fickyhw6-libu2f-host-1.1.6/bin
patching script interpreter paths in /nix/store/1zp3lxjqbh9nahrjs2rmdph4fickyhw6-libu2f-host-1.1.6
checking for references to /build in /nix/store/1zp3lxjqbh9nahrjs2rmdph4fickyhw6-libu2f-host-1.1.6...
/nix/store/1zp3lxjqbh9nahrjs2rmdph4fickyhw6-libu2f-host-1.1.6
```
