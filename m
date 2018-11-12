From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polar-bookshelf: 1.0.11 -> 1.0.13
Date: Mon, 12 Nov 2018 00:53:07 +0000
Message-ID: <50238.c437722282@nixpkgs.nixlore.dev>
In-Reply-To: <50238@nixpkgs.nixlore.dev>
References: <50238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50238#issuecomment-437722282
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50238&attempt_id=59263e9d-f708-4c15-a70d-9b721dfe49cc)

Attempted: polar-bookshelf

Partial log (click to expand)
```
shrinking /nix/store/qf1aa14bjp8wxrd8skb3v5lxsljnb86y-polar-bookshelf-1.0.13/share/polar-bookshelf/polar-bookshelf
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/qf1aa14bjp8wxrd8skb3v5lxsljnb86y-polar-bookshelf-1.0.13/lib  /nix/store/qf1aa14bjp8wxrd8skb3v5lxsljnb86y-polar-bookshelf-1.0.13/bin
patching script interpreter paths in /nix/store/qf1aa14bjp8wxrd8skb3v5lxsljnb86y-polar-bookshelf-1.0.13
checking for references to /build in /nix/store/qf1aa14bjp8wxrd8skb3v5lxsljnb86y-polar-bookshelf-1.0.13...
automatically fixing dependencies for ELF files
searching for dependencies of /nix/store/qf1aa14bjp8wxrd8skb3v5lxsljnb86y-polar-bookshelf-1.0.13/lib/libffmpeg.so
searching for dependencies of /nix/store/qf1aa14bjp8wxrd8skb3v5lxsljnb86y-polar-bookshelf-1.0.13/lib/libnode.so
searching for dependencies of /nix/store/qf1aa14bjp8wxrd8skb3v5lxsljnb86y-polar-bookshelf-1.0.13/share/polar-bookshelf/polar-bookshelf
/nix/store/qf1aa14bjp8wxrd8skb3v5lxsljnb86y-polar-bookshelf-1.0.13
```
