From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ncurses6: 20171125 -> 6.1
Date: Tue, 13 Feb 2018 16:05:02 +0000
Message-ID: <34477.c365313220@nixpkgs.nixlore.dev>
In-Reply-To: <34477@nixpkgs.nixlore.dev>
References: <34477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34477#issuecomment-365313220
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34477&attempt_id=005dae57-410f-4fe8-977f-22af7c1a40ea)

Partial log (click to expand)
```
cannot build derivation '/nix/store/9a3ghpilrgc34fb12vsnj1487y0k085m-flex-2.6.4.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/h39kd0nkvwy04z5svpx6ixb1kxsgdkn7-CF-osx-10.10.5.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/3c1hd0p7a1sr3sfqv6gmzciybnhqh1pl-bootstrap_cmds-dev-tools-7.0.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/imdj66pwismabp7flw4z4j4lhfn5fjcx-python-2.7.14.drv': 14 dependencies couldn't be built
cannot build derivation '/nix/store/xaf387j2zagdjbi9kkd5ba2xplkbp3wv-xnu-osx-10.11.6.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/3nflqhvdf16c9bjqm3p8yk0p2p2jpl34-IOKit-osx-10.11.6.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/x7rkgsjgifjbss5m0xj1yzi6rmwr4xy7-configd-osx-10.8.5.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/2174rpdralvv6i03fcsp9xp8d33az3w2-python-2.7.14.drv': 15 dependencies couldn't be built
cannot build derivation '/nix/store/0dfs3inj9ffr6h3w6qwsnv0s2n0f7375-htop-2.1.0.drv': 5 dependencies couldn't be built
error: build of '/nix/store/0dfs3inj9ffr6h3w6qwsnv0s2n0f7375-htop-2.1.0.drv', '/nix/store/yccxiwb5gyq290d42h7wraflxa3krxv0-ncurses-6.1.drv' failed
```
