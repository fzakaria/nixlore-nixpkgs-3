From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipes: 1.2.0 -> 1.16.1
Date: Thu, 29 Mar 2018 18:42:47 +0000
Message-ID: <38061.c377333598@nixpkgs.nixlore.dev>
In-Reply-To: <38061@nixpkgs.nixlore.dev>
References: <38061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38061#issuecomment-377333598
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38061&attempt_id=111f44bb-ef85-4bee-bb5f-f12a0472f0fa)

Attempted: pipes

Partial log (click to expand)
```
building
build flags: SHELL=/nix/store/x030a63qdilnv02pkivfjg44pdxsh5km-bash-4.4-p19/bin/bash
Checking dependencies...
/nix/store/x030a63qdilnv02pkivfjg44pdxsh5km-bash-4.4-p19/bin/bash: line 7: gcc: command not found
/nix/store/x030a63qdilnv02pkivfjg44pdxsh5km-bash-4.4-p19/bin/bash: line 8: perl: command not found
gcc -Wall -W -O2 -pedantic -DVERSION=\"1.16.1\"   -c -o plis.o plis.c
/nix/store/x030a63qdilnv02pkivfjg44pdxsh5km-bash-4.4-p19/bin/bash: gcc: command not found
make: *** [<builtin>: plis.o] Error 127
builder for '/nix/store/kf8q6d8hm6l3iw8w61wzd7nm2xp863cj-pipes-1.16.1.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/kf8q6d8hm6l3iw8w61wzd7nm2xp863cj-pipes-1.16.1.drv' failed
```
