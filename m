From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] borgbackup: 1.1.6 -> 1.1.7
Date: Sun, 12 Aug 2018 11:13:25 +0000
Message-ID: <44933.c412335618@nixpkgs.nixlore.dev>
In-Reply-To: <44933@nixpkgs.nixlore.dev>
References: <44933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44933#issuecomment-412335618
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44933&attempt_id=2a3214fa-cd0f-4376-8966-e8d6959507c1)

Attempted: borgbackup

Partial log (click to expand)
```
skipping 'src/borg/platform/linux.c' Cython extension (up-to-date)
building 'borg.platform.linux' extension
gcc -Wno-unused-result -Wsign-compare -DNDEBUG -g -fwrapv -O3 -Wall -fPIC -I/nix/store/vydv641m4qrlsdhcd537qkw00q843cr5-python3-3.6.6/include/python3.6m -c src/borg/platform/linux.c -o build/temp.linux-x86_64-3.6/src/borg/platform/linux.o
gcc -pthread -shared build/temp.linux-x86_64-3.6/src/borg/platform/linux.o -L/nix/store/vydv641m4qrlsdhcd537qkw00q843cr5-python3-3.6.6/lib -lacl -lpython3.6m -o /build/borgbackup-1.1.7/src/borg/platform/linux.cpython-36m-x86_64-linux-gnu.so

----------------------------------------------------------------------
Ran 0 tests in 0.000s

OK
/nix/store/g12vaf39qhav3wg530wzlfwnwjv0cvar-borgbackup-1.1.7
```
