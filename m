From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] borgbackup: 1.1.4 -> 1.1.5
Date: Sun, 01 Apr 2018 14:50:39 +0000
Message-ID: <38298.c377791988@nixpkgs.nixlore.dev>
In-Reply-To: <38298@nixpkgs.nixlore.dev>
References: <38298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38298#issuecomment-377791988
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38298&attempt_id=8a4660ea-b1f6-47a7-8cc3-77c1b6524340)

Attempted: borgbackup

Partial log (click to expand)
```
skipping 'src/borg/platform/linux.c' Cython extension (up-to-date)
building 'borg.platform.linux' extension
gcc -Wno-unused-result -Wsign-compare -DNDEBUG -g -fwrapv -O3 -Wall -Wstrict-prototypes -fPIC -I/nix/store/dm6n8imydr8bdhr4j6l6wwfx8h99h781-python3-3.6.4/include/python3.6m -c src/borg/platform/linux.c -o build/temp.linux-aarch64-3.6/src/borg/platform/linux.o
gcc -pthread -shared build/temp.linux-aarch64-3.6/src/borg/platform/linux.o -L/nix/store/dm6n8imydr8bdhr4j6l6wwfx8h99h781-python3-3.6.4/lib -lacl -lpython3.6m -o /build/borgbackup-1.1.5/src/borg/platform/linux.cpython-36m-aarch64-linux-gnu.so

----------------------------------------------------------------------
Ran 0 tests in 0.000s

OK
/nix/store/77ndahg84yssvp2a549va3sp7al7y896-borgbackup-1.1.5
```
