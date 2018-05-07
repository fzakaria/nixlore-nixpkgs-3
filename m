From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] i3lock-color: fix manpage-name and manpage
Date: Mon, 07 May 2018 21:23:11 +0000
Message-ID: <40095.c387211045@nixpkgs.nixlore.dev>
In-Reply-To: <40095@nixpkgs.nixlore.dev>
References: <40095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40095#issuecomment-387211045
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40095&attempt_id=ddf3146d-6d87-44f9-bf81-83fcf93d9be3)

Attempted: i3lock-color

Partial log (click to expand)
```
    ^~~~
    int
1 warning and 3 errors generated.
make[2]: *** [Makefile:683: i3lock-jpg.o] Error 1
make[2]: Leaving directory '/private/tmp/nix-build-i3lock-color-2.11-c.drv-0/source/x86_64-apple-darwin16.3.0'
make[1]: *** [Makefile:444: all] Error 2
make[1]: Leaving directory '/private/tmp/nix-build-i3lock-color-2.11-c.drv-0/source/x86_64-apple-darwin16.3.0'
make: *** [Makefile:426: all] Error 2
builder for '/nix/store/2s3srxyxjw0wxjfpnxjzjyhmj6ybjqgh-i3lock-color-2.11-c.drv' failed with exit code 2
error: build of '/nix/store/2s3srxyxjw0wxjfpnxjzjyhmj6ybjqgh-i3lock-color-2.11-c.drv' failed
```
