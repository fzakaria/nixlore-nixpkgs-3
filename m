From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] valgrind: enable debug info
Date: Mon, 24 Sep 2018 15:25:41 +0000
Message-ID: <47251.c424015770@nixpkgs.nixlore.dev>
In-Reply-To: <47251@nixpkgs.nixlore.dev>
References: <47251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47251#issuecomment-424015770
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47251&attempt_id=0af84e80-2bb6-4f91-92eb-477276f62d66)

Attempted: valgrind

Partial log (click to expand)
```
cannot build derivation '/nix/store/630rl9w4gpy0qzyfzxjg5bqvjj4ha88y-hook.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/zj5f2kapcjdnk3b9yn0wmifq7w8pwfxd-flex-2.6.4.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/7jd8ymw7ivwnfs539z96kask7prqfl8y-bootstrap_cmds-dev-tools-7.0.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/cpzh74jf74pqiwxz68szj646gkw8rp12-xnu-osx-10.11.6.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/50xs5xpgsn6g81g1j5glbw10g5zpyyml-IOKit-osx-10.11.6.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/dj80kb5f2iljwk9vs2l7iyaf75f2mkjq-configd-osx-10.8.5.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/v74w6szfx6z1waxs14qbxcnrwcxzn62a-python-2.7.15.drv': 15 dependencies couldn't be built
cannot build derivation '/nix/store/i05by8nfn956614z9xhfllajhcj0a1jz-gdb-8.1.1.drv': 13 dependencies couldn't be built
cannot build derivation '/nix/store/3lxz4ywr878q8cj7yjvz69kr8l9l36j5-valgrind-3.13.0.drv': 8 dependencies couldn't be built
error: build of '/nix/store/3lxz4ywr878q8cj7yjvz69kr8l9l36j5-valgrind-3.13.0.drv' failed
```
