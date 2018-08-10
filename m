From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mruby: init at 1.4.1
Date: Fri, 10 Aug 2018 23:02:45 +0000
Message-ID: <44840.c412227857@nixpkgs.nixlore.dev>
In-Reply-To: <44840@nixpkgs.nixlore.dev>
References: <44840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44840#issuecomment-412227857
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44840&attempt_id=304e6771-9763-48ae-a456-c5ee18dfef68)

Attempted: mruby

Partial log (click to expand)
```
ar: creating archive /private/tmp/nix-build-mruby-1.4.1.drv-0/source/build/host/lib/libmruby_core.a
LD    build/host/bin/mrbc
sh: gcc: command not found
sh: gcc: command not found
rake aborted!
Command Failed: [gcc  -o "/private/tmp/nix-build-mruby-1.4.1.drv-0/source/build/host/bin/mrbc" "/private/tmp/nix-build-mruby-1.4.1.drv-0/source/build/host/mrbgems/mruby-bin-mrbc/tools/mrbc/mrbc.o" "/private/tmp/nix-build-mruby-1.4.1.drv-0/source/build/host/lib/libmruby_core.a"  -lm ]

make: *** [Makefile:8: all] Error 1
builder for '/nix/store/wns3by431vjkbc83mlmwrci3fazg7rpd-mruby-1.4.1.drv' failed with exit code 2
error: build of '/nix/store/wns3by431vjkbc83mlmwrci3fazg7rpd-mruby-1.4.1.drv' failed
```
