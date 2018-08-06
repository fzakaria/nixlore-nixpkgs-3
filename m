From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimNox: drop
Date: Mon, 06 Aug 2018 20:07:23 +0000
Message-ID: <44569.c410836772@nixpkgs.nixlore.dev>
In-Reply-To: <44569@nixpkgs.nixlore.dev>
References: <44569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44569#issuecomment-410836772
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44569&attempt_id=77798217-8ede-4449-9d1f-1b560d2c6c91)

Attempted: ezquake

Partial log (click to expand)
```
                 from common.h:35,
                 from qwsvdef.h:26,
                 from pr_cmds.c:22:
/nix/store/vdl3qn9q5a6jjrb16dv56xgap7rms6ri-glibc-2.27-dev/include/bits/stdio2.h:64:10: note: '__builtin___snprintf_chk' output between 4 and 209 bytes into a destination of size 64
   return __builtin___snprintf_chk (__s, __n, __USE_FORTIFY_LEVEL - 1,
          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
        __bos (__s), __fmt, __va_arg_pack ());
        ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
builder for '/nix/store/qbz6kyp42q1swbr3hn4w7555v41qwrkc-ezquake-3.0.1.drv' failed with exit code 2
error: build of '/nix/store/qbz6kyp42q1swbr3hn4w7555v41qwrkc-ezquake-3.0.1.drv' failed
```
