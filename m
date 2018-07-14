From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ncurses: fix enableStatic option to do what it says
Date: Sat, 14 Jul 2018 06:49:13 +0000
Message-ID: <43497.c405003792@nixpkgs.nixlore.dev>
In-Reply-To: <43497@nixpkgs.nixlore.dev>
References: <43497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43497#issuecomment-405003792
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43497&attempt_id=4fd6aeaa-8b27-4c7c-ab14-f688ef67d351)

Attempted: ncurses, ncurses5

The following builds were skipped because they don't evaluate on x86_64-darwin: pkgsMusl.ncurses, pkgsMusl.ncurses5

Partial log (click to expand)
```
[31;1merror:[0m Musl libc only supports Linux systems.

Cannot nix-instantiate `pkgsMusl.ncurses5' because:
[31;1merror:[0m Musl libc only supports Linux systems.

these paths will be fetched (0.38 MiB download, 2.99 MiB unpacked):
  /nix/store/r8psghzmq44plgh4npcm33h0vgxrwpik-ncurses-6.1-abi5-compat
copying path '/nix/store/r8psghzmq44plgh4npcm33h0vgxrwpik-ncurses-6.1-abi5-compat' from 'https://cache.nixos.org'...
/nix/store/3mrldk4v82yjzh2ycnx8wnycpqmahar8-ncurses-6.1
/nix/store/r8psghzmq44plgh4npcm33h0vgxrwpik-ncurses-6.1-abi5-compat
```
