From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] borgbackup: 1.1.5 -> 1.1.6
Date: Tue, 12 Jun 2018 12:50:12 +0000
Message-ID: <41845.c396577591@nixpkgs.nixlore.dev>
In-Reply-To: <41845@nixpkgs.nixlore.dev>
References: <41845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41845#issuecomment-396577591
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41845&attempt_id=22fb1979-0080-46cd-ab24-d1f747ad1029)

Attempted: borgbackup

Partial log (click to expand)
```
skipping 'src/borg/platform/linux.c' Cython extension (up-to-date)
building 'borg.platform.linux' extension
gcc -Wno-unused-result -Wsign-compare -DNDEBUG -g -fwrapv -O3 -Wall -Wstrict-prototypes -fPIC -I/nix/store/rsa1rsd6c6szy0dmi61599b33aqiy269-python3-3.6.5/include/python3.6m -c src/borg/platform/linux.c -o build/temp.linux-x86_64-3.6/src/borg/platform/linux.o
gcc -pthread -shared build/temp.linux-x86_64-3.6/src/borg/platform/linux.o -L/nix/store/rsa1rsd6c6szy0dmi61599b33aqiy269-python3-3.6.5/lib -lacl -lpython3.6m -o /build/borgbackup-1.1.6/src/borg/platform/linux.cpython-36m-x86_64-linux-gnu.so

----------------------------------------------------------------------
Ran 0 tests in 0.000s

OK
/nix/store/2wlzvnff3ay4pzdd1hm5shvahca7gzcb-borgbackup-1.1.6
```
