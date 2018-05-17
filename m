From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Fix/tryton update
Date: Thu, 17 May 2018 06:47:21 +0000
Message-ID: <40606.c389762645@nixpkgs.nixlore.dev>
In-Reply-To: <40606@nixpkgs.nixlore.dev>
References: <40606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40606#issuecomment-389762645
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40606&attempt_id=667e2700-f124-4775-8eed-871afe1eff2a)

Attempted: python2.pkgs.goocalendar, python2.pkgs.cdecimal

Partial log (click to expand)
```
gcc -fno-strict-aliasing -g -O2 -DNDEBUG -g -fwrapv -O3 -Wall -Wstrict-prototypes -fPIC -DCONFIG_64=1 -DASM=1 -UNDEBUG -I/nix/store/l9j2jsc9flrbmpf799nw9wdq59gpwms8-python-2.7.14/include/python2.7 -c cdecimal2.c -o build/temp.linux-x86_64-2.7/cdecimal2.o
gcc -pthread -shared -lgcc_s build/temp.linux-x86_64-2.7/basearith.o build/temp.linux-x86_64-2.7/constants.o build/temp.linux-x86_64-2.7/context.o build/temp.linux-x86_64-2.7/convolute.o build/temp.linux-x86_64-2.7/crt.o build/temp.linux-x86_64-2.7/difradix2.o build/temp.linux-x86_64-2.7/fnt.o build/temp.linux-x86_64-2.7/fourstep.o build/temp.linux-x86_64-2.7/io.o build/temp.linux-x86_64-2.7/memory.o build/temp.linux-x86_64-2.7/mpdecimal.o build/temp.linux-x86_64-2.7/numbertheory.o build/temp.linux-x86_64-2.7/sixstep.o build/temp.linux-x86_64-2.7/transpose.o build/temp.linux-x86_64-2.7/cdecimal2.o -L/nix/store/l9j2jsc9flrbmpf799nw9wdq59gpwms8-python-2.7.14/lib -lpython2.7 -o build/lib.linux-x86_64-2.7/cdecimal.so
copying build/lib.linux-x86_64-2.7/cdecimal.so ->

----------------------------------------------------------------------
Ran 0 tests in 0.000s

OK
/nix/store/b04bnya3g59cm8dkhzzq5dzk4yy2m28h-python2.7-GooCalendar-0.3
/nix/store/hbjxvvb1iq32wrsrgp79530cknr24741-python2.7-cdecimal-2.3
```
