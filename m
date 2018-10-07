From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] howl: init at 0.5.3
Date: Sun, 07 Oct 2018 21:03:25 +0000
Message-ID: <47979.c427686844@nixpkgs.nixlore.dev>
In-Reply-To: <47979@nixpkgs.nixlore.dev>
References: <47979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47979#issuecomment-427686844
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47979&attempt_id=8057dd7a-f3d3-44ce-9098-1237da29a589)

Attempted: howl

Partial log (click to expand)
```
/nix/store/f2lp21azk4w88f17zgf4mji64agb18ga-bash-4.4-p23/bin/bash: gcc: command not found
/nix/store/f2lp21azk4w88f17zgf4mji64agb18ga-bash-4.4-p23/bin/bash: gcc: command not found
/nix/store/f2lp21azk4w88f17zgf4mji64agb18ga-bash-4.4-p23/bin/bash: gcc: command not found
Makefile:268: *** Unsupported target architecture.  Stop.
make[2]: Leaving directory '/private/tmp/nix-build-howl-0.5.3.drv-0/howl-0.5.3/src/deps/LuaJIT-2.1.0-beta3/src'
make[1]: *** [Makefile:113: default] Error 2
make[1]: Leaving directory '/private/tmp/nix-build-howl-0.5.3.drv-0/howl-0.5.3/src/deps/LuaJIT-2.1.0-beta3'
make: *** [Makefile:58: deps/LuaJIT-2.1.0-beta3/src/libluajit.a] Error 2
builder for '/nix/store/h3fjvcvcwdfm5y09l0xrarmbnzczi5in-howl-0.5.3.drv' failed with exit code 2
error: build of '/nix/store/h3fjvcvcwdfm5y09l0xrarmbnzczi5in-howl-0.5.3.drv' failed
```
