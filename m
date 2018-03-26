From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] util-linux: 2.31.1 -> 2.32
Date: Mon, 26 Mar 2018 00:16:20 +0000
Message-ID: <37814.c376015579@nixpkgs.nixlore.dev>
In-Reply-To: <37814@nixpkgs.nixlore.dev>
References: <37814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37814#issuecomment-376015579
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37814&attempt_id=93105ee7-6077-4608-8e5d-d71afe4a8b69)

Attempted: utillinux, utillinuxMinimal

Partial log (click to expand)
```
                 from ../src/basic/hashmap.h:30,
                 from ../src/shared/bus-util.h:31,
                 from ../src/core/timer.c:25:
../src/basic/missing.h:528:17: error: expected identifier before numeric constant
 #define MS_MOVE 8192
                 ^
ninja: build stopped: subcommand failed.
builder for '/nix/store/a1mh59q1jxjppc3pwfiiksw56ydaw08r-systemd-238.drv' failed with exit code 1
cannot build derivation '/nix/store/jmyyjgzrn2qffyhvmdaz8c33gbcadszi-util-linux-2.32.drv': 1 dependencies couldn't be built
error: build of '/nix/store/jmyyjgzrn2qffyhvmdaz8c33gbcadszi-util-linux-2.32.drv' failed
```
