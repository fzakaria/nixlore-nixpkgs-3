From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Switch Nixpkgs to using more NetBSD stuff for MUSL
Date: Thu, 31 May 2018 18:24:58 +0000
Message-ID: <41320.c393628347@nixpkgs.nixlore.dev>
In-Reply-To: <41320@nixpkgs.nixlore.dev>
References: <41320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41320#issuecomment-393628347
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41320&attempt_id=e931fd71-b4c1-47a5-ba6c-84f586f723d4)

Attempted: mg

Partial log (click to expand)
```
./def.h:42:9: warning: 'TRUE' macro redefined [-Wmacro-redefined]
#define TRUE    1               /* True, yes, good, etc.         */
        ^
/nix/store/apmsjghssi4wyfbx7wdaar5bxbdn0rcr-bsd-compat-netbsd-7.1.2/include/rpc/types.h:59:10: note: previous definition is here
#       define TRUE     (1)
               ^
2 warnings generated.
2 warnings generated.
builder for '/nix/store/x48sqfxlr6v6hykksp6zdkbx0wq7lsl3-mg-20171014.drv' failed with exit code 2
error: build of '/nix/store/x48sqfxlr6v6hykksp6zdkbx0wq7lsl3-mg-20171014.drv' failed
```
