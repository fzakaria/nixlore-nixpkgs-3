From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] netbsd: 7.1.2 -> 8.0
Date: Fri, 21 Sep 2018 04:39:59 +0000
Message-ID: <47098.c423411138@nixpkgs.nixlore.dev>
In-Reply-To: <47098@nixpkgs.nixlore.dev>
References: <47098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47098#issuecomment-423411138
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47098&attempt_id=7fcd3c81-428e-478f-ad84-60d643ea11ee)

Attempted: netbsd.libcurses

Partial log (click to expand)
```
builder for '/nix/store/2yb6pzgn57g29rxxvg1k55m10978s0vc-bsd-fts-netbsd-8.0.drv' failed with exit code 1
cannot build derivation '/nix/store/igv3062g6m2ixb57pmg3bca9nrwvxrs0-bsd-xinstall-netbsd-8.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/6f41spwjsimiwww859rxjdbmqcvdbhbs-bsd-lorder-netbsd-8.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/iv3bwzzv0al0xxms42g9zxw3rq1w4zbq-bsd-stat-netbsd-8.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/hdvx7d0894ahmn1b2wvd9mzxvqpjn0s2-bsd-tsort-netbsd-8.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/z6qdsdw5hxd56v7jajr406dj18vkp7wl-bsd-nbperf-netbsd-8.0.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/gikwlm0rkfa2az6xpmsclzgmgr2c662v-bsd-tic-netbsd-8.0.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/simfwn3n4x6rm168wcc1ixv0vk1lqzsk-bsd-libterminfo-netbsd-8.0.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/1qblqw92pz98b4xmsqknlyhna1z0z5ai-bsd-libcurses-netbsd-8.0.drv': 5 dependencies couldn't be built
error: build of '/nix/store/1qblqw92pz98b4xmsqknlyhna1z0z5ai-bsd-libcurses-netbsd-8.0.drv' failed
```
