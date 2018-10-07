From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] howl: init at 0.5.3
Date: Sun, 07 Oct 2018 21:57:35 +0000
Message-ID: <47979.c427690625@nixpkgs.nixlore.dev>
In-Reply-To: <47979@nixpkgs.nixlore.dev>
References: <47979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47979#issuecomment-427690625
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47979&attempt_id=30151699-17c1-4e10-84e5-4f5449b8d67c)

Attempted: howl

Partial log (click to expand)
```
        /build/howl-0.5.3/lib/ext/moonscript/moonscript/base.lua:90: in function 'loadstring'
        /build/howl-0.5.3/lib/ext/moonscript/moonscript/base.lua:79: in function </build/howl-0.5.3/lib/ext/moonscript/moonscript/base.lua:66>
        [C]: in function 'require'
        /build/howl-0.5.3/lib/howl/init.lua:171: in function </build/howl-0.5.3/lib/howl/init.lua:167>
        [C]: in function 'pcall'
        /build/howl-0.5.3/lib/howl/init.lua:215: in main chunk

make: *** [Makefile:74: bytecode] Error 123
builder for '/nix/store/8jw6dgql92sg8y07x09xcsh59nv7ckf7-howl-0.5.3.drv' failed with exit code 2
error: build of '/nix/store/8jw6dgql92sg8y07x09xcsh59nv7ckf7-howl-0.5.3.drv' failed
```
