From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dovecot: 2.3.0.1 -> 2.3.1
Date: Wed, 28 Mar 2018 15:24:39 +0000
Message-ID: <38000.c376927170@nixpkgs.nixlore.dev>
In-Reply-To: <38000@nixpkgs.nixlore.dev>
References: <38000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38000#issuecomment-376927170
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38000&attempt_id=532d3e30-ae2c-4962-802d-55f282cb248f)

Attempted: dovecot, dovecot_pigeonhole

The following builds were skipped because they don't evaluate on x86_64-linux: dovecotWithPgSQL

Partial log (click to expand)
```
libtool: link: gcc -shared  -fPIC -DPIC  .libs/managesieve-settings.o    -g -O2 -fstack-protector-strong   -Wl,-soname -Wl,libmanagesieve_settings.so -o .libs/libmanagesieve_settings.so
libtool: link: ( cd ".libs" && rm -f "libmanagesieve_settings.la" && ln -s "../libmanagesieve_settings.la" "libmanagesieve_settings.la" )
make[3]: Leaving directory '/tmp/nix-build-dovecot-pigeonhole-0.5.0.1.drv-0/dovecot-2.3-pigeonhole-0.5.0.1/src/managesieve'
make[2]: *** [Makefile:428: all-recursive] Error 1
make[2]: Leaving directory '/tmp/nix-build-dovecot-pigeonhole-0.5.0.1.drv-0/dovecot-2.3-pigeonhole-0.5.0.1/src'
make[1]: *** [Makefile:743: all-recursive] Error 1
make[1]: Leaving directory '/tmp/nix-build-dovecot-pigeonhole-0.5.0.1.drv-0/dovecot-2.3-pigeonhole-0.5.0.1'
make: *** [Makefile:602: all] Error 2
builder for ‘/nix/store/k37wmh0s8mk7rxzh4is8p8nmi4xgrwz6-dovecot-pigeonhole-0.5.0.1.drv’ failed with exit code 2
error: build of ‘/nix/store/k37wmh0s8mk7rxzh4is8p8nmi4xgrwz6-dovecot-pigeonhole-0.5.0.1.drv’ failed
```
