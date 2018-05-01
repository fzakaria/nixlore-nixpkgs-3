From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] GNUs on Darwin
Date: Tue, 01 May 2018 15:14:01 +0000
Message-ID: <39790.c385696124@nixpkgs.nixlore.dev>
In-Reply-To: <39790@nixpkgs.nixlore.dev>
References: <39790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39790#issuecomment-385696124
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39790&attempt_id=5369b65f-9fdd-4b08-be62-cffe1164f2ba)

Attempted: mailutils

Partial log (click to expand)
```
   ^~~~~
make[3]: *** [Makefile:1146: common.o] Error 1
make[3]: Leaving directory '/build/mailutils-3.4/frm'
make[2]: *** [Makefile:1221: all-recursive] Error 1
make[2]: Leaving directory '/build/mailutils-3.4/frm'
make[1]: *** [Makefile:1173: all-recursive] Error 1
make[1]: Leaving directory '/build/mailutils-3.4'
make: *** [Makefile:1058: all] Error 2
builder for '/nix/store/9pg5bqndw71diach36ymgfqk62dgi5sg-mailutils-3.4.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/9pg5bqndw71diach36ymgfqk62dgi5sg-mailutils-3.4.drv' failed
```
