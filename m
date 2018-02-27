From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxc: 3.0.1 -> 4.0.4
Date: Tue, 27 Feb 2018 08:32:41 +0000
Message-ID: <35821.c368786318@nixpkgs.nixlore.dev>
In-Reply-To: <35821@nixpkgs.nixlore.dev>
References: <35821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35821#issuecomment-368786318
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35821&attempt_id=29dec1d6-329e-4d92-be70-eb7bc4436fe9)

Partial log (click to expand)
```
collect2: error: ld returned 1 exit status
make[3]: *** [Makefile:616: octopus] Error 1
make[3]: Leaving directory '/tmp/nix-build-octopus-7.2.drv-0/octopus-7.2/src/main'
make[2]: *** [Makefile:448: all-recursive] Error 1
make[2]: Leaving directory '/tmp/nix-build-octopus-7.2.drv-0/octopus-7.2/src'
make[1]: *** [Makefile:495: all-recursive] Error 1
make[1]: Leaving directory '/tmp/nix-build-octopus-7.2.drv-0/octopus-7.2'
make: *** [Makefile:436: all] Error 2
builder for ‘/nix/store/81qaqg70widsfnwhx88y47h0k2kf8pz4-octopus-7.2.drv’ failed with exit code 2
error: build of ‘/nix/store/81qaqg70widsfnwhx88y47h0k2kf8pz4-octopus-7.2.drv’ failed
```
