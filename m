From: "guyzmo" <guyzmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs search hanging the system
Date: Sun, 22 Feb 2015 16:13:35 +0000
Message-ID: <6515.c75442643@nixpkgs.nixlore.dev>
In-Reply-To: <6515@nixpkgs.nixlore.dev>
References: <6515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6515#issuecomment-75442643
X-GitHub-Login: guyzmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ok, below is me installing an updated avr package. I went out for 45 minutes, so I'm sorry for the delay, and I used `nox` because when it's not refreshing, it's lightning fast.

```
% command time nox avr
Refreshing cache
1 avr8-burn-omat-2.1.2 (nixpkgs.avr8burnomat)
    GUI tool for avrdude
2 avra-1.3.0 (nixpkgs.avra)
    Assember for the Atmel AVR microcontroller family
3 avrdude-6.1 (nixpkgs.avrdude)
    Command-line tool for programming Atmel AVR microcontrollers
4 avrdudess-2.2.20140102 (nixpkgs.avrdudess)
    GUI for AVRDUDE (AVR microcontroller programmer)
5 avr-gcc-libc (nixpkgs.avrgcclibc)
    AVR development environment including binutils, avr-gcc and avr-libc
6 pypy2.4-avro-1.7.6 (nixpkgs.pypyPackages.avro)
    A serialization and RPC framework
7 python2.7-avro-1.7.6 (nixpkgs.python27Packages.avro)
    A serialization and RPC framework
8 python3.3-avro3k-1.7.7-SNAPSHOT (nixpkgs.python33Packages.avro3k)
    A serialization and RPC framework
9 python3.4-avro3k-1.7.7-SNAPSHOT (nixpkgs.python34Packages.avro3k)
    A serialization and RPC framework
Packages to install: 5
replacing old ‘avr-gcc-libc’
installing ‘avr-gcc-libc’
13.99user 7.57system 37:45.85elapsed 0%CPU (0avgtext+0avgdata 2128584maxresident)k
1829624inputs+19168outputs (26090major+814086minor)pagefaults 0swaps
```
