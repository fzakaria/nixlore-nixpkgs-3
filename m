From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arc-theme: 2017-05-12 -> 2018-07-13
Date: Wed, 26 Sep 2018 13:50:16 +0000
Message-ID: <43490.c424722584@nixpkgs.nixlore.dev>
In-Reply-To: <43490@nixpkgs.nixlore.dev>
References: <43490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43490#issuecomment-424722584
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43490&attempt_id=8fe4b7b5-18df-4bec-871f-c5a52ed80a2b)

Attempted: arc-theme

Partial log (click to expand)
```
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/build/source'
make[1]: Leaving directory '/build/source'
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/b8svz8gnl07hvnppch6xd188mypnc00w-arc-theme-20180715
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/b8svz8gnl07hvnppch6xd188mypnc00w-arc-theme-20180715
checking for references to /build in /nix/store/b8svz8gnl07hvnppch6xd188mypnc00w-arc-theme-20180715...
/nix/store/b8svz8gnl07hvnppch6xd188mypnc00w-arc-theme-20180715
```
