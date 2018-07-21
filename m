From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ola: 0.10.6 -> 0.10.7
Date: Sat, 21 Jul 2018 21:23:24 +0000
Message-ID: <43920.c406824344@nixpkgs.nixlore.dev>
In-Reply-To: <43920@nixpkgs.nixlore.dev>
References: <43920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43920#issuecomment-406824344
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43920&attempt_id=867ffbfc-f453-4e4d-b16b-a9dc90c25c9a)

Attempted: ola

Partial log (click to expand)
```
shrinking /nix/store/6nd3gjx8iil1a713n5q8s72zg2ppkx7n-ola-0.10.7/lib/libolaartnetconf.so.0.0.0
shrinking /nix/store/6nd3gjx8iil1a713n5q8s72zg2ppkx7n-ola-0.10.7/lib/libolaserverplugininterface.so.0.0.0
shrinking /nix/store/6nd3gjx8iil1a713n5q8s72zg2ppkx7n-ola-0.10.7/lib/libola.so.1.0.1
shrinking /nix/store/6nd3gjx8iil1a713n5q8s72zg2ppkx7n-ola-0.10.7/lib/libolacommon.so.0.0.0
gzipping man pages under /nix/store/6nd3gjx8iil1a713n5q8s72zg2ppkx7n-ola-0.10.7/share/man/
strip is /nix/store/7iyn7gn33i7xxjgmwf25k20246y6nd9d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6nd3gjx8iil1a713n5q8s72zg2ppkx7n-ola-0.10.7/lib  /nix/store/6nd3gjx8iil1a713n5q8s72zg2ppkx7n-ola-0.10.7/bin
patching script interpreter paths in /nix/store/6nd3gjx8iil1a713n5q8s72zg2ppkx7n-ola-0.10.7
checking for references to /build in /nix/store/6nd3gjx8iil1a713n5q8s72zg2ppkx7n-ola-0.10.7...
/nix/store/6nd3gjx8iil1a713n5q8s72zg2ppkx7n-ola-0.10.7
```
