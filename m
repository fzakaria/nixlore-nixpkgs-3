From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] PostgreSQL 10.5, 9.6.10, 9.5.14, 9.4.19 & 9.3.24 updates.
Date: Thu, 16 Aug 2018 21:28:34 +0000
Message-ID: <45146.c413690328@nixpkgs.nixlore.dev>
In-Reply-To: <45146@nixpkgs.nixlore.dev>
References: <45146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45146#issuecomment-413690328
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45146&attempt_id=90df35eb-a8b4-4910-a1cc-5fbc5aa66ead)

Attempted: postgresql100, postgresql93, postgresql94, postgresql95, postgresql96

Partial log (click to expand)
```
gcc -Wall -Wmissing-prototypes -Wpointer-arith -Wdeclaration-after-statement -Wendif-labels -Wmissing-format-attribute -Wformat-security -fno-strict-aliasing -fwrapv -fexcess-precision=standard -Wno-format-truncation -O2 -I../../../../src/include -D_GNU_SOURCE -I/nix/store/z0mhz75i2dlabbwqzrmbd9h4k4ff5phd-libxml2-2.9.8-dev/include/libxml2   -c -o preptlist.o preptlist.c
gcc -Wall -Wmissing-prototypes -Wpointer-arith -Wdeclaration-after-statement -Wendif-labels -Wmissing-format-attribute -Wformat-security -fno-strict-aliasing -fwrapv -fexcess-precision=standard -Wno-format-truncation -O2 -I../../../../src/include -D_GNU_SOURCE -I/nix/store/z0mhz75i2dlabbwqzrmbd9h4k4ff5phd-libxml2-2.9.8-dev/include/libxml2   -c -o prepsecurity.o prepsecurity.c
building of '/nix/store/j5kk4r8vwalc1lxjx7b181z4vh57n1fn-postgresql-10.5.drv' timed out after 3600 seconds
building of '/nix/store/p3g29smx18qgh369k9rksjyp1aw5brn0-postgresql-9.6.10.drv' timed out after 3600 seconds
( echo src/backend/libpq/be-fsstubs.o src/backend/libpq/be-secure.o src/backend/libpq/auth.o src/backend/libpq/crypt.o src/backend/libpq/hba.o src/backend/libpq/ip.o src/backend/libpq/md5.o src/backend/libpq/pqcomm.o src/backend/libpq/pqformat.o src/backend/libpq/pqsignal.o ) >objfiles.txt
building of '/nix/store/axcyh5a454nd71ka3cg61kn8dnbdk2k8-postgresql-9.3.24.drv' timed out after 3600 seconds
building of '/nix/store/lyq3jd1nzr2ay1nps7zhm67aq060m0j1-postgresql-9.5.14.drv' timed out after 3600 seconds
gcc -Wall -Wmissing-prototypes -Wpointer-arith -Wdeclaration-after-statement -Wendif-labels -Wmissing-format-attribute -Wformat-security -fno-strict-aliasing -fwrapv -fexcess-precision=standard -Wno-format-truncation -O2 -I../../../../src/include -D_GNU_SOURCE -I/nix/store/z0mhz75i2dlabbwqzrmbd9h4k4ff5phd-libxml2-2.9.8-dev/include/libxml2   -c -o prepqual.o prepqual.c
building of '/nix/store/86r754dyvb7f2lkzb8a3598diczw3br4-postgresql-9.4.19.drv' timed out after 3600 seconds
error: build of '/nix/store/86r754dyvb7f2lkzb8a3598diczw3br4-postgresql-9.4.19.drv', '/nix/store/axcyh5a454nd71ka3cg61kn8dnbdk2k8-postgresql-9.3.24.drv', '/nix/store/j5kk4r8vwalc1lxjx7b181z4vh57n1fn-postgresql-10.5.drv', '/nix/store/lyq3jd1nzr2ay1nps7zhm67aq060m0j1-postgresql-9.5.14.drv', '/nix/store/p3g29smx18qgh369k9rksjyp1aw5brn0-postgresql-9.6.10.drv' failed
```
