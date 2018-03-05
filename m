From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freedroidrpg: init at 0.16.1
Date: Mon, 05 Mar 2018 07:14:57 +0000
Message-ID: <36327.c370329505@nixpkgs.nixlore.dev>
In-Reply-To: <36327@nixpkgs.nixlore.dev>
References: <36327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36327#issuecomment-370329505
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36327&attempt_id=7006955d-8b72-4223-b28c-ffa7ec69bc65)

Partial log (click to expand)
```
1 error generated.
make[3]: *** [Makefile:668: init.o] Error 1
make[3]: Leaving directory '/private/tmp/nix-build-freedroidrpg-0.16.1.drv-0/freedroidrpg-0.16.1/src'
make[2]: *** [Makefile:352: all] Error 2
make[2]: Leaving directory '/private/tmp/nix-build-freedroidrpg-0.16.1.drv-0/freedroidrpg-0.16.1/src'
make[1]: *** [Makefile:474: all-recursive] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-freedroidrpg-0.16.1.drv-0/freedroidrpg-0.16.1'
make: *** [Makefile:354: all] Error 2
builder for '/nix/store/rjnaydw8rahdclgm6f821lq6jb2pm4f9-freedroidrpg-0.16.1.drv' failed with exit code 2
error: build of '/nix/store/rjnaydw8rahdclgm6f821lq6jb2pm4f9-freedroidrpg-0.16.1.drv' failed
```
