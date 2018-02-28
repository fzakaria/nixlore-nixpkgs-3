From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qgis: 2.18.15 -> 2.18.16
Date: Wed, 28 Feb 2018 20:17:29 +0000
Message-ID: <35983.c369368958@nixpkgs.nixlore.dev>
In-Reply-To: <35983@nixpkgs.nixlore.dev>
References: <35983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35983#issuecomment-369368958
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35983&attempt_id=21ad6729-5e2f-4979-9a50-0d85c7be5db0)

Partial log (click to expand)
```
gcc -DHAVE_CONFIG_H -I. -I..  -I..   -g -O2 -c test_syr2k.c
gcc -DHAVE_CONFIG_H -I. -I..  -I..   -g -O2 -c test_syrk.c
gcc -DHAVE_CONFIG_H -I. -I..  -I..   -g -O2 -c test_tbmv.c
gcc -DHAVE_CONFIG_H -I. -I..  -I..   -g -O2 -c test_tbsv.c
gcc -DHAVE_CONFIG_H -I. -I..  -I..   -g -O2 -c test_tpmv.c
gcc -DHAVE_CONFIG_H -I. -I..  -I..   -g -O2 -c test_tpsv.c
gcc -DHAVE_CONFIG_H -I. -I..  -I..   -g -O2 -c test_trmm.c
building of '/nix/store/vphhsb14n5nq6kbyihcz8xf93y0sgnzz-gsl-2.4.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/s4dba28wc6mps24rbk9q1bbb6wlhhy26-qgis-2.18.16.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/s4dba28wc6mps24rbk9q1bbb6wlhhy26-qgis-2.18.16.drv' failed
```
