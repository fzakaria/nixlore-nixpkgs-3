From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yojimbo: init at 1.1
Date: Thu, 11 Oct 2018 16:08:48 +0000
Message-ID: <48214.c429016166@nixpkgs.nixlore.dev>
In-Reply-To: <48214@nixpkgs.nixlore.dev>
References: <48214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48214#issuecomment-429016166
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48214&attempt_id=a99a9b67-d487-4eba-9e02-2d37bf05862f)

Attempted: yojimbo

Partial log (click to expand)
```
Generated soak.make...
Done (71ms).
==== Building yojimbo (debug_x64) ====
netcode.c
gcc: error: unrecognized command line option '-m64'
gcc: error: unrecognized command line option '-msse2'
make[1]: *** [yojimbo.make:126: obj/x64/Debug/yojimbo/netcode.o] Error 1
make: *** [Makefile:49: yojimbo] Error 2
builder for '/nix/store/z80yc18ih094f7fnag352q5hx98bgnnj-yojimbo.drv' failed with exit code 2
error: build of '/nix/store/z80yc18ih094f7fnag352q5hx98bgnnj-yojimbo.drv' failed
```
