From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mariadb.connector-c: 2.3.6 -> 2.3.7
Date: Tue, 16 Oct 2018 07:03:05 +0000
Message-ID: <48078.c430124263@nixpkgs.nixlore.dev>
In-Reply-To: <48078@nixpkgs.nixlore.dev>
References: <48078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48078#issuecomment-430124263
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48078&attempt_id=6e2107d7-5f3a-4bb9-aeda-65e2260f484e)

Attempted: mariadb.connector-c

The following builds were skipped because they don't evaluate on x86_64-darwin: unixODBCDrivers.mariadb

Partial log (click to expand)
```
cannot build derivation '/nix/store/6gyhhmffxc3n3ix3x1wn4s5fqisk7c26-xnu-osx-10.11.6.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/9xa79rfilv70lfgpvd7rvsp5khqhh1kx-IOKit-osx-10.11.6.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/gs1k4wvlinanf68kar02vfljddrlpjy8-curl-7.61.1.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/51z57c74fhk499pr7n6bi1ir96ihrcaq-configd-osx-10.8.5.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/0pzdp7frrqjk1511pn1v8ngwrw6y4py2-python-2.7.15.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/na1m677g7g6w2f6kd20p2dhk9x6sadi0-libxml2-2.9.8.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/0md94qwim378yzf2li5lfwy93g9vgixa-libarchive-3.3.2.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/254vdhqq1bvns1rln5snn8958m6h4jgf-cmake-3.12.1.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/30lz14fv7rgzrrbhg8awf22rchkgicz7-mariadb-connector-c-2.3.7.drv': 4 dependencies couldn't be built
error: build of '/nix/store/30lz14fv7rgzrrbhg8awf22rchkgicz7-mariadb-connector-c-2.3.7.drv' failed
```
