From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] enlightenment: remove bashism from patch
Date: Fri, 11 May 2018 02:30:30 +0000
Message-ID: <40311.c388241423@nixpkgs.nixlore.dev>
In-Reply-To: <40311@nixpkgs.nixlore.dev>
References: <40311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40311#issuecomment-388241423
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40311&attempt_id=3d1d0495-653c-4a61-b5af-cbd8b48437a2)

Attempted: enlightenment.enlightenment

Partial log (click to expand)
```
make[4]: *** [Makefile:54389: lib/efl/interfaces/efl_player.eo.lua] Error 1
make[4]: *** [Makefile:54389: lib/ecore_con/efl_net_server_udp_client.eo.lua] Error 1
make[4]: *** [Makefile:54389: lib/ecore/efl_loop_fd.eo.lua] Error 1
make[3]: *** [Makefile:51883: all-recursive] Error 1
make[2]: *** [Makefile:17421: all] Error 2
make[1]: *** [Makefile:2971: all-recursive] Error 1
make: *** [Makefile:2066: all] Error 2
builder for '/nix/store/6r1f7wxlkmrraa862klca9lamppi9yf9-efl-1.20.7.drv' failed with exit code 2
cannot build derivation '/nix/store/q6275chw5qsmvw6h2zcm2czn9g2ricn4-enlightenment-0.22.3.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/q6275chw5qsmvw6h2zcm2czn9g2ricn4-enlightenment-0.22.3.drv' failed
```
