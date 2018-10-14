From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spectmorph: init at 0.4.1
Date: Sun, 14 Oct 2018 22:40:30 +0000
Message-ID: <48362.c429669549@nixpkgs.nixlore.dev>
In-Reply-To: <48362@nixpkgs.nixlore.dev>
References: <48362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48362#issuecomment-429669549
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48362&attempt_id=8f3b2645-e418-45af-8f3b-6ef838727ef4)

Attempted: spectmorph

Partial log (click to expand)
```
       float *spectrum = reinterpret_cast <float *> (&out[0]);
                                                      ^~~
                                                      putw
make[2]: *** [Makefile:653: smnoisedecoder.lo] Error 1
make[2]: Leaving directory '/build/spectmorph-0.4.1/lib'
make[1]: *** [Makefile:537: all-recursive] Error 1
make[1]: Leaving directory '/build/spectmorph-0.4.1'
make: *** [Makefile:435: all] Error 2
builder for '/nix/store/kzyg442jj3icalpp2r6yd89rbhyxlf6a-spectmorph-0.4.1.drv' failed with exit code 2
error: build of '/nix/store/kzyg442jj3icalpp2r6yd89rbhyxlf6a-spectmorph-0.4.1.drv' failed
```
