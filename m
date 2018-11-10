From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bzflag: 2.4.16 -> 2.4.18
Date: Sat, 10 Nov 2018 19:42:27 +0000
Message-ID: <50205.c437614378@nixpkgs.nixlore.dev>
In-Reply-To: <50205@nixpkgs.nixlore.dev>
References: <50205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50205#issuecomment-437614378
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50205&attempt_id=39466e84-133d-48d4-925c-47c12fb3bb9f)

Attempted: bzflag

Partial log (click to expand)
```
shrinking /nix/store/v7sk94c1yd0ikvm0g6cn5jiyyl5pkr7w-bzflag-2.4.18/lib/bzflag/airspawn.so
shrinking /nix/store/v7sk94c1yd0ikvm0g6cn5jiyyl5pkr7w-bzflag-2.4.18/bin/bzadmin
shrinking /nix/store/v7sk94c1yd0ikvm0g6cn5jiyyl5pkr7w-bzflag-2.4.18/bin/bzflag
shrinking /nix/store/v7sk94c1yd0ikvm0g6cn5jiyyl5pkr7w-bzflag-2.4.18/bin/bzfs
gzipping man pages under /nix/store/v7sk94c1yd0ikvm0g6cn5jiyyl5pkr7w-bzflag-2.4.18/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/v7sk94c1yd0ikvm0g6cn5jiyyl5pkr7w-bzflag-2.4.18/lib  /nix/store/v7sk94c1yd0ikvm0g6cn5jiyyl5pkr7w-bzflag-2.4.18/bin
patching script interpreter paths in /nix/store/v7sk94c1yd0ikvm0g6cn5jiyyl5pkr7w-bzflag-2.4.18
checking for references to /build in /nix/store/v7sk94c1yd0ikvm0g6cn5jiyyl5pkr7w-bzflag-2.4.18...
/nix/store/v7sk94c1yd0ikvm0g6cn5jiyyl5pkr7w-bzflag-2.4.18
```
