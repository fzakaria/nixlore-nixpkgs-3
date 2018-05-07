From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tsearch_extras: 0.2 -> 0.3
Date: Mon, 07 May 2018 03:06:13 +0000
Message-ID: <40057.c386945160@nixpkgs.nixlore.dev>
In-Reply-To: <40057@nixpkgs.nixlore.dev>
References: <40057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40057#issuecomment-386945160
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40057&attempt_id=4c37da3e-bc53-4fe7-b572-0542a94b17ce)

Attempted: tsearch_extras

Partial log (click to expand)
```
gcc -Wall -Wmissing-prototypes -Wpointer-arith -Wdeclaration-after-statement -Wendif-labels -Wmissing-format-attribute -Wformat-security -fno-strict-aliasing -fwrapv -fexcess-precision=standard -O2 -fPIC -L/nix/store/p09idrqrvz28ajmipcfinv7565kkm3v3-postgresql-9.6.8-lib/lib -L/nix/store/nxxy7c3a13476j9y9js5rqb8h5kwi4yb-libxml2-2.9.7/lib  -Wl,--as-needed -Wl,-rpath,'/nix/store/p09idrqrvz28ajmipcfinv7565kkm3v3-postgresql-9.6.8-lib/lib',--enable-new-dtags  -shared -o tsearch_extras.so tsearch_extras.o
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/jrlzsz7i7w5p3az143g6g9ac4v0gpslh-tsearch-extras-0.3
shrinking /nix/store/jrlzsz7i7w5p3az143g6g9ac4v0gpslh-tsearch-extras-0.3/lib/tsearch_extras.so
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jrlzsz7i7w5p3az143g6g9ac4v0gpslh-tsearch-extras-0.3/lib  /nix/store/jrlzsz7i7w5p3az143g6g9ac4v0gpslh-tsearch-extras-0.3/bin
patching script interpreter paths in /nix/store/jrlzsz7i7w5p3az143g6g9ac4v0gpslh-tsearch-extras-0.3
checking for references to /build in /nix/store/jrlzsz7i7w5p3az143g6g9ac4v0gpslh-tsearch-extras-0.3...
/nix/store/jrlzsz7i7w5p3az143g6g9ac4v0gpslh-tsearch-extras-0.3
```
