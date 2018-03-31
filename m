From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openfst: 1.6.6 -> 1.6.7
Date: Sat, 31 Mar 2018 08:48:47 +0000
Message-ID: <38190.c377677671@nixpkgs.nixlore.dev>
In-Reply-To: <38190@nixpkgs.nixlore.dev>
References: <38190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38190#issuecomment-377677671
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38190&attempt_id=1e3f0eca-1416-41c9-abaf-08086140cb2a)

Attempted: openfst

Partial log (click to expand)
```
/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash ../../libtool  --tag=CXX   --mode=compile g++ -DHAVE_CONFIG_H   -I./../include  -fno-exceptions -funsigned-char  -std=c++11 -c -o minimize.lo minimize.cc
libtool: compile:  g++ -DHAVE_CONFIG_H -I./../include -fno-exceptions -funsigned-char -std=c++11 -c minimize.cc  -fPIC -DPIC -o .libs/minimize.o
/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash ../../libtool  --tag=CXX   --mode=compile g++ -DHAVE_CONFIG_H   -I./../include  -fno-exceptions -funsigned-char  -std=c++11 -c -o print.lo print.cc
libtool: compile:  g++ -DHAVE_CONFIG_H -I./../include -fno-exceptions -funsigned-char -std=c++11 -c print.cc  -fPIC -DPIC -o .libs/print.o
/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash ../../libtool  --tag=CXX   --mode=compile g++ -DHAVE_CONFIG_H   -I./../include  -fno-exceptions -funsigned-char  -std=c++11 -c -o project.lo project.cc
libtool: compile:  g++ -DHAVE_CONFIG_H -I./../include -fno-exceptions -funsigned-char -std=c++11 -c project.cc  -fPIC -DPIC -o .libs/project.o
/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/bash ../../libtool  --tag=CXX   --mode=compile g++ -DHAVE_CONFIG_H   -I./../include  -fno-exceptions -funsigned-char  -std=c++11 -c -o prune.lo prune.cc
libtool: compile:  g++ -DHAVE_CONFIG_H -I./../include -fno-exceptions -funsigned-char -std=c++11 -c prune.cc  -fPIC -DPIC -o .libs/prune.o
building of '/nix/store/nj64c5valgrqb1s3yn709scvv0199b8v-openfst-1.6.7.drv' timed out after 3600 seconds
[31;1merror:[0m build of '/nix/store/nj64c5valgrqb1s3yn709scvv0199b8v-openfst-1.6.7.drv' failed
```
