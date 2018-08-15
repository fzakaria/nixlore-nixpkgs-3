From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linbox: Add darwin support
Date: Wed, 15 Aug 2018 10:58:48 +0000
Message-ID: <45015.c413163980@nixpkgs.nixlore.dev>
In-Reply-To: <45015@nixpkgs.nixlore.dev>
References: <45015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45015#issuecomment-413163980
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45015&attempt_id=06e3d082-b272-40cb-9c11-7fabe37e1ad0)

Attempted: linbox

Partial log (click to expand)
```
libtool: link: g++ -O2 -Wall -g -I.. -I/nix/store/7xhkxgq1nnq9rmqwjlqw8yqfcs0g4z1z-givaro-4.0.4/include -fabi-version=6 -fopenmp -o test-solve test-solve.o -fopenmp  -L/nix/store/7xhkxgq1nnq9rmqwjlqw8yqfcs0g4z1z-givaro-4.0.4/lib /nix/store/7xhkxgq1nnq9rmqwjlqw8yqfcs0g4z1z-givaro-4.0.4/lib/libgivaro.so -lm /nix/store/qmaa42qqjq97n5n9j0p43ps97rb2qaiz-gmp-6.1.2/lib/libgmpxx.so /nix/store/qmaa42qqjq97n5n9j0p43ps97rb2qaiz-gmp-6.1.2/lib/libgmp.so /nix/store/ri3iwhv860fq7nkcyc8aqj586idj87p2-gcc-7.3.0-lib/lib/../lib64/libstdc++.so -lopenblas -fopenmp -Wl,-rpath -Wl,/nix/store/7xhkxgq1nnq9rmqwjlqw8yqfcs0g4z1z-givaro-4.0.4/lib -Wl,-rpath -Wl,/nix/store/qmaa42qqjq97n5n9j0p43ps97rb2qaiz-gmp-6.1.2/lib -Wl,-rpath -Wl,/nix/store/ri3iwhv860fq7nkcyc8aqj586idj87p2-gcc-7.3.0-lib/lib/../lib64 -Wl,-rpath -Wl,/nix/store/7xhkxgq1nnq9rmqwjlqw8yqfcs0g4z1z-givaro-4.0.4/lib -Wl,-rpath -Wl,/nix/store/qmaa42qqjq97n5n9j0p43ps97rb2qaiz-gmp-6.1.2/lib -Wl,-rpath -Wl,/nix/store/ri3iwhv860fq7nkcyc8aqj586idj87p2-gcc-7.3.0-lib/lib/../lib64
PASS: test-solve
g++ -DHAVE_CONFIG_H -I. -I..    -O2  -Wall -g  -I..  -I/nix/store/7xhkxgq1nnq9rmqwjlqw8yqfcs0g4z1z-givaro-4.0.4/include -fabi-version=6 -fopenmp -c -o test-fgemv.o test-fgemv.C
/nix/store/7q3ayirslrcva28wava6zpjcflcz1h3b-bash-4.4-p23/bin/bash ../libtool  --tag=CXX   --mode=link g++ -O2  -Wall -g  -I..  -I/nix/store/7xhkxgq1nnq9rmqwjlqw8yqfcs0g4z1z-givaro-4.0.4/include -fabi-version=6 -fopenmp   -o test-fgemv test-fgemv.o  -L/nix/store/7xhkxgq1nnq9rmqwjlqw8yqfcs0g4z1z-givaro-4.0.4/lib -lgivaro -lgmp -lgmpxx  -fopenmp -lopenblas
libtool: link: g++ -O2 -Wall -g -I.. -I/nix/store/7xhkxgq1nnq9rmqwjlqw8yqfcs0g4z1z-givaro-4.0.4/include -fabi-version=6 -fopenmp -o test-fgemv test-fgemv.o -fopenmp  -L/nix/store/7xhkxgq1nnq9rmqwjlqw8yqfcs0g4z1z-givaro-4.0.4/lib /nix/store/7xhkxgq1nnq9rmqwjlqw8yqfcs0g4z1z-givaro-4.0.4/lib/libgivaro.so -lm /nix/store/qmaa42qqjq97n5n9j0p43ps97rb2qaiz-gmp-6.1.2/lib/libgmpxx.so /nix/store/qmaa42qqjq97n5n9j0p43ps97rb2qaiz-gmp-6.1.2/lib/libgmp.so /nix/store/ri3iwhv860fq7nkcyc8aqj586idj87p2-gcc-7.3.0-lib/lib/../lib64/libstdc++.so -lopenblas -fopenmp -Wl,-rpath -Wl,/nix/store/7xhkxgq1nnq9rmqwjlqw8yqfcs0g4z1z-givaro-4.0.4/lib -Wl,-rpath -Wl,/nix/store/qmaa42qqjq97n5n9j0p43ps97rb2qaiz-gmp-6.1.2/lib -Wl,-rpath -Wl,/nix/store/ri3iwhv860fq7nkcyc8aqj586idj87p2-gcc-7.3.0-lib/lib/../lib64 -Wl,-rpath -Wl,/nix/store/7xhkxgq1nnq9rmqwjlqw8yqfcs0g4z1z-givaro-4.0.4/lib -Wl,-rpath -Wl,/nix/store/qmaa42qqjq97n5n9j0p43ps97rb2qaiz-gmp-6.1.2/lib -Wl,-rpath -Wl,/nix/store/ri3iwhv860fq7nkcyc8aqj586idj87p2-gcc-7.3.0-lib/lib/../lib64
PASS: test-fgemv
g++ -DHAVE_CONFIG_H -I. -I..    -O2  -Wall -g  -I..  -I/nix/store/7xhkxgq1nnq9rmqwjlqw8yqfcs0g4z1z-givaro-4.0.4/include -fabi-version=6 -fopenmp -c -o regression-check.o regression-check.C
building of '/nix/store/dz69pjwjyigxpqkwa51qr8cgln0f7nhv-fflas-ffpack-2.3.2.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/6aw3qsc5i7yy79hp6zrbcx8chpg1jw1x-linbox-1.5.2.drv': 1 dependencies couldn't be built
error: build of '/nix/store/6aw3qsc5i7yy79hp6zrbcx8chpg1jw1x-linbox-1.5.2.drv' failed
```
