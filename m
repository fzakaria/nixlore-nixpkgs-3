From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ngadmin: fix version
Date: Sat, 26 Dec 2026 20:02:39 +0000
Message-ID: <604474.c8102045206@nixpkgs.nixlore.dev>
In-Reply-To: <604474@nixpkgs.nixlore.dev>
References: <604474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604474#issuecomment-8102045206
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 604474`
Commit: `92360b798d0547ef5d8e4d52adab95f32545b969`

---
### `x86_64-linux`

  ✅ 1 package built:

- ngadmin

---
### `aarch64-linux`

  ✅ 1 package built:

- ngadmin

---
### `aarch64-darwin`

  ❌ 1 package failed to build:

- ngadmin

---

ngadmin
<pre>make[3]: Leaving directory &#x27;/nix/var/nix/builds/nix-43435-3020105578/source/raw/include&#x27;
Making all in src
make[3]: Entering directory &#x27;/nix/var/nix/builds/nix-43435-3020105578/source/raw/src&#x27;
/nix/store/xqc34cbrl0n9cs00cpk2yszdnh2ivkc6-bash-5.3p20/bin/bash ../../libtool  --tag=CC   --mode=compile clang -std=gnu23 -DHAVE_CONFIG_H -I. -I../..  -I../../raw/include/ -I../../lib/include/  -fno-strict-aliasing -Wall -Wextra -Os -fomit-frame-pointer -c -o librawnsdp_la-attr.lo `test -f &#x27;attr.c&#x27; || echo &#x27;./&#x27;`attr.c
/nix/store/xqc34cbrl0n9cs00cpk2yszdnh2ivkc6-bash-5.3p20/bin/bash ../../libtool  --tag=CC   --mode=compile clang -std=gnu23 -DHAVE_CONFIG_H -I. -I../..  -I../../raw/include/ -I../../lib/include/  -fno-strict-aliasing -Wall -Wextra -Os -fomit-frame-pointer -c -o librawnsdp_la-list.lo `test -f &#x27;list.c&#x27; || echo &#x27;./&#x27;`list.c
libtool: compile:  clang -std=gnu23 -DHAVE_CONFIG_H -I. -I../.. -I../../raw/include/ -I../../lib/include/ -fno-strict-aliasing -Wall -Wextra -Os -fomit-frame-pointer -c attr.c  -fno-common -DPIC -o .libs/librawnsdp_la-attr.o
libtool: compile:  clang -std=gnu23 -DHAVE_CONFIG_H -I. -I../.. -I../../raw/include/ -I../../lib/include/ -fno-strict-aliasing -Wall -Wextra -Os -fomit-frame-pointer -c list.c  -fno-common -DPIC -o .libs/librawnsdp_la-list.o
In file included from attr.c:5:
../../lib/include/ngadmin.h:16:10: fatal error: &#x27;netinet/ether.h&#x27; file not found
   16 | #include &lt;netinet/ether.h&gt;
      |          ^~~~~~~~~~~~~~~~~
1 error generated.
make[3]: *** [Makefile:409: librawnsdp_la-attr.lo] Error 1
make[3]: *** Waiting for unfinished jobs....
make[3]: Leaving directory &#x27;/nix/var/nix/builds/nix-43435-3020105578/source/raw/src&#x27;
make[2]: *** [Makefile:360: all-recursive] Error 1
make[2]: Leaving directory &#x27;/nix/var/nix/builds/nix-43435-3020105578/source/raw&#x27;
make[1]: *** [Makefile:427: all-recursive] Error 1
make[1]: Leaving directory &#x27;/nix/var/nix/builds/nix-43435-3020105578/source&#x27;
make: *** [Makefile:359: all] Error 2</pre>
