From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Various GNOME updates
Date: Tue, 24 Apr 2018 11:45:10 +0000
Message-ID: <39402.c383901320@nixpkgs.nixlore.dev>
In-Reply-To: <39402@nixpkgs.nixlore.dev>
References: <39402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39402#issuecomment-383901320
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39402&attempt_id=1e5f03f9-e124-4366-a946-ec9d1981bb57)

Attempted: gnome3.epiphany, gnome3.sushi, libhttpseverywhere, orca

Partial log (click to expand)
```
make[2]: Entering directory '/build/source/tools'
gcc -DHAVE_CONFIG_H -I. -I../liblouis  -Wall -Wextra -Wno-override-init -I../liblouis -I../tools/gnulib -I../tools/gnulib   -g -O2 -c -o lou_allround.o lou_allround.c
make[2]: *** No rule to make target '../tools/libbrlcheck.la', needed by 'lou_allround'.  Stop.
make[2]: Leaving directory '/build/source/tools'
make[1]: *** [Makefile:1376: all-recursive] Error 1
make[1]: Leaving directory '/build/source/tools'
make: *** [Makefile:998: all-recursive] Error 1
builder for '/nix/store/jc0ckzcqaf80c2286iv3v1s5byajsnyh-liblouis-3.5.0.drv' failed with exit code 2
cannot build derivation '/nix/store/kkjl1ac9vk8b49gd7354ih0hc8nzjjr0-orca-3.28.1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/kkjl1ac9vk8b49gd7354ih0hc8nzjjr0-orca-3.28.1.drv' failed
```
