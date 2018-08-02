From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [18.03] gnomeExtensions.system-monitor: init at v33 (cherry-picked from master)
Date: Thu, 02 Aug 2018 02:44:42 +0000
Message-ID: <43020.c409787935@nixpkgs.nixlore.dev>
In-Reply-To: <43020@nixpkgs.nixlore.dev>
References: <43020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43020#issuecomment-409787935
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43020&attempt_id=979e6001-ac57-4615-92fa-59534dc6fbe0)

Attempted: gnomeExtensions.system-monitor

Partial log (click to expand)
```
make[3]: Leaving directory '/private/tmp/nix-build-libgtop-2.38.0.drv-0/libgtop-2.38.0/lib'
make[2]: *** [Makefile:444: all] Error 2
make[2]: Leaving directory '/private/tmp/nix-build-libgtop-2.38.0.drv-0/libgtop-2.38.0/lib'
make[1]: *** [Makefile:569: all-recursive] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-libgtop-2.38.0.drv-0/libgtop-2.38.0'
make: *** [Makefile:453: all] Error 2
builder for '/nix/store/q1v1vdc3wql43ijp2zxprzi86xvdz0qj-libgtop-2.38.0.drv' failed with exit code 2
cannot build derivation '/nix/store/ksxg6xn10vav3n31g504czn2nb8xpwzk-paths_and_nonexisting_dirs.patch.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/m7gm1y20k6qpr365s7pq2xxdri9nnjvj-gnome-shell-system-monitor-33.drv': 2 dependencies couldn't be built
error: build of '/nix/store/m7gm1y20k6qpr365s7pq2xxdri9nnjvj-gnome-shell-system-monitor-33.drv' failed
```
