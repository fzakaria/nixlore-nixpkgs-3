From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libqrencode: 3.4.4 -> 4.0.0
Date: Tue, 27 Feb 2018 16:25:41 +0000
Message-ID: <35800.c368936855@nixpkgs.nixlore.dev>
In-Reply-To: <35800@nixpkgs.nixlore.dev>
References: <35800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35800#issuecomment-368936855
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35800&attempt_id=589c36ff-8a4a-4cdb-90eb-5c4bfa88d3af)

Partial log (click to expand)
```
tinyformat.h:803:9: note: here
         case 'g':
         ^~~~
make[2]: *** [Makefile:5236: libbitcoin_server_a-miner.o] Error 1
make[2]: Leaving directory '/build/source/src'
make[1]: *** [Makefile:8562: all-recursive] Error 1
make[1]: Leaving directory '/build/source/src'
make: *** [Makefile:678: all-recursive] Error 1
builder for '/nix/store/jy4r0nckavd2rpm3lj9zxdr8gn4jc315-namecoin-nc0.13.0rc1.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/jy4r0nckavd2rpm3lj9zxdr8gn4jc315-namecoin-nc0.13.0rc1.drv' failed
```
