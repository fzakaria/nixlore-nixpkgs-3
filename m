From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i3lock-color: 2.10.1-1-c -> 2.11-c
Date: Thu, 03 May 2018 12:27:52 +0000
Message-ID: <39749.c386278575@nixpkgs.nixlore.dev>
In-Reply-To: <39749@nixpkgs.nixlore.dev>
References: <39749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39749#issuecomment-386278575
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39749&attempt_id=661bdce5-314d-4dee-968d-f5cd52f975e1)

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
builder for '/nix/store/5m5p2fgi2c4mznq8lpq7nnr1j7ynp4iq-i3lock-color-2.11-c.drv' failed with exit code 2
error: build of '/nix/store/5m5p2fgi2c4mznq8lpq7nnr1j7ynp4iq-i3lock-color-2.11-c.drv' failed
```
