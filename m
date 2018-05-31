From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [18.03] procps-ng: 3.3.12 -> 3.3.15
Date: Thu, 31 May 2018 18:58:38 +0000
Message-ID: <41326.c393641307@nixpkgs.nixlore.dev>
In-Reply-To: <41326@nixpkgs.nixlore.dev>
References: <41326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41326#issuecomment-393641307
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41326&attempt_id=26b6317e-d2f7-444f-beea-ce72811fa8dd)

Attempted: procps-ng

Partial log (click to expand)
```
   return __builtin___sprintf_chk (__s, __USE_FORTIFY_LEVEL - 1,
          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       __bos (__s), __fmt, __va_arg_pack ());
       ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
make[2]: Leaving directory '/build/procps-ng-3.3.12'
make[1]: *** [Makefile:1672: all-recursive] Error 1
make[1]: Leaving directory '/build/procps-ng-3.3.12'
make: *** [Makefile:950: all] Error 2
builder for '/nix/store/j4sl6jxm15dz51cbmfqksfackgghd0ij-procps-3.3.12.drv' failed with exit code 2
error: build of '/nix/store/j4sl6jxm15dz51cbmfqksfackgghd0ij-procps-3.3.12.drv' failed
```
