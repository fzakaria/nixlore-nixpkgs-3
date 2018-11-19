From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] knot-dns: 2.7.3 -> 2.7.4
Date: Mon, 19 Nov 2018 13:42:46 +0000
Message-ID: <50721.c439896558@nixpkgs.nixlore.dev>
In-Reply-To: <50721@nixpkgs.nixlore.dev>
References: <50721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50721#issuecomment-439896558
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50721&attempt_id=8cbd0bb6-a17d-440f-baa3-30d7b7402315)

Attempted: knot-dns

Partial log (click to expand)
```

Failed 3/5386 tests, 99.94% okay, 3 tests skipped.
Files=80,  Tests=5386,  28.34 seconds (5.49 usr + 6.12 sys = 11.61 CPU)
make[2]: *** [Makefile:2369: check-local] Error 1
make[2]: Leaving directory '/private/tmp/nix-build-knot-dns-2.7.4.drv-0/knot-2.7.4/tests'
make[1]: *** [Makefile:2217: check-am] Error 2
make[1]: Leaving directory '/private/tmp/nix-build-knot-dns-2.7.4.drv-0/knot-2.7.4/tests'
make: *** [Makefile:469: check-recursive] Error 1
builder for '/nix/store/pyz330fvr25fd6xa3hrzqd1vkidzl11i-knot-dns-2.7.4.drv' failed with exit code 2
error: build of '/nix/store/pyz330fvr25fd6xa3hrzqd1vkidzl11i-knot-dns-2.7.4.drv' failed
```
