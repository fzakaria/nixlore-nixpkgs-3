From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pigz: 2.3.4 -> 2.4
Date: Fri, 09 Mar 2018 18:03:15 +0000
Message-ID: <36668.c371894847@nixpkgs.nixlore.dev>
In-Reply-To: <36668@nixpkgs.nixlore.dev>
References: <36668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36668#issuecomment-371894847
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36668&attempt_id=c7f991ca-93ef-4209-8ebb-df279556c8f4)

Partial log (click to expand)
```
make: *** [<builtin>: pigz.o] Error 127
make: *** Waiting for unfinished jobs....
/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash: gcc: command not found
make: *** [<builtin>: yarn.o] Error 127
/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash: gcc: command not found
make: *** [<builtin>: try.o] Error 127
/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash: gcc: command not found
make: *** [Makefile:21: deflate.o] Error 127
builder for '/nix/store/dlh0r3abb6xcavlg23bmxh2hs96m0f9b-pigz-2.4.drv' failed with exit code 2
error: build of '/nix/store/dlh0r3abb6xcavlg23bmxh2hs96m0f9b-pigz-2.4.drv' failed
```
