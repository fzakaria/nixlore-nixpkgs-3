From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i3lock/i3lock-color: meta: improve description
Date: Tue, 08 May 2018 20:54:28 +0000
Message-ID: <40142.c387539249@nixpkgs.nixlore.dev>
In-Reply-To: <40142@nixpkgs.nixlore.dev>
References: <40142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40142#issuecomment-387539249
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40142&attempt_id=0d418c0a-531e-4d7e-ac68-d59d11fb4c4e)

Attempted: i3lock, i3lock-color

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
