From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] root: 6.10.08 -> 6.12.06
Date: Wed, 28 Feb 2018 21:17:36 +0000
Message-ID: <36001.c369385947@nixpkgs.nixlore.dev>
In-Reply-To: <36001@nixpkgs.nixlore.dev>
References: <36001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36001#issuecomment-369385947
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36001&attempt_id=9209671c-e2a9-44a0-bfdc-e4cc1640be23)

Partial log (click to expand)
```
/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash ../libtool  --tag=CC   --mode=compile gcc -DHAVE_CONFIG_H -I. -I..  -I..   -g -O2 -c -o pareto.lo pareto.c
libtool: compile:  gcc -DHAVE_CONFIG_H -I. -I.. -I.. -g -O2 -c pareto.c  -fPIC -DPIC -o .libs/pareto.o
/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash ../libtool  --tag=CC   --mode=compile gcc -DHAVE_CONFIG_H -I. -I..  -I..   -g -O2 -c -o paretoinv.lo paretoinv.c
libtool: compile:  gcc -DHAVE_CONFIG_H -I. -I.. -I.. -g -O2 -c paretoinv.c  -fPIC -DPIC -o .libs/paretoinv.o
/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash ../libtool  --tag=CC   --mode=compile gcc -DHAVE_CONFIG_H -I. -I..  -I..   -g -O2 -c -o rayleigh.lo rayleigh.c
libtool: compile:  gcc -DHAVE_CONFIG_H -I. -I.. -I.. -g -O2 -c rayleigh.c  -fPIC -DPIC -o .libs/rayleigh.o
/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash ../libtool  --tag=CC   --mode=compile gcc -DHAVE_CONFIG_H -I. -I..  -I..   -g -O2 -c -o rayleighinv.lo rayleighinv.c
building of '/nix/store/vphhsb14n5nq6kbyihcz8xf93y0sgnzz-gsl-2.4.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/svjb6yapnaicxvs6lp6c0qp9fgi7w204-root-6.12.06.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/svjb6yapnaicxvs6lp6c0qp9fgi7w204-root-6.12.06.drv' failed
```
