From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hyperscan: 5.1.0 -> 5.1.1
Date: Sun, 14 Apr 2019 23:12:53 +0000
Message-ID: <59500.r226418240@nixpkgs.nixlore.dev>
In-Reply-To: <59500@nixpkgs.nixlore.dev>
References: <59500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59500#pullrequestreview-226418240
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Reverse dependency rspamd failed to build:
```
builder for '/nix/store/bxhx78ybg92zycgb2am7wnfn05bcanvj-rspamd-1.9.0.drv' failed with exit code 2; last 10 log lines:
   #include "hs.h"
            ^~~~~~
  compilation terminated.
  make[2]: *** [src/CMakeFiles/rspamd-server.dir/build.make:618: src/CMakeFiles/rspamd-server.dir/libutil/map_helpers.c.o] Error 1
  make[2]: *** Waiting for unfinished jobs....
  make[1]: *** [CMakeFiles/Makefile2:1541: src/CMakeFiles/rspamd-server.dir/all] Error 2
  make[1]: *** Waiting for unfinished jobs....
  [ 62%] Linking C shared library libTH.so
  [ 62%] Built target TH
  make: *** [Makefile:130: all] Error 2

```
