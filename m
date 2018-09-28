From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] drone: 0.8.5 -> 0.8.6
Date: Fri, 28 Sep 2018 18:05:46 +0000
Message-ID: <47470.c425519758@nixpkgs.nixlore.dev>
In-Reply-To: <47470@nixpkgs.nixlore.dev>
References: <47470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47470#issuecomment-425519758
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47470&attempt_id=3a6db54e-e321-468a-bdf2-23174943b3ea)

Attempted: drone

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/8km407lbkng2h41r58c0802s6lpk00nw-drone.io-0.8.6-20180727-c481507-bin
shrinking /nix/store/8km407lbkng2h41r58c0802s6lpk00nw-drone.io-0.8.6-20180727-c481507-bin/bin/drone-agent
shrinking /nix/store/8km407lbkng2h41r58c0802s6lpk00nw-drone.io-0.8.6-20180727-c481507-bin/bin/drone-server
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8km407lbkng2h41r58c0802s6lpk00nw-drone.io-0.8.6-20180727-c481507-bin/bin
patching script interpreter paths in /nix/store/8km407lbkng2h41r58c0802s6lpk00nw-drone.io-0.8.6-20180727-c481507-bin
checking for references to /build in /nix/store/8km407lbkng2h41r58c0802s6lpk00nw-drone.io-0.8.6-20180727-c481507-bin...
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
/nix/store/8km407lbkng2h41r58c0802s6lpk00nw-drone.io-0.8.6-20180727-c481507-bin
```
