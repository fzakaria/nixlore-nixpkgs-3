From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exempi: patch CVE-2018-12648, enable tests
Date: Fri, 28 Sep 2018 21:31:27 +0000
Message-ID: <47496.c425571972@nixpkgs.nixlore.dev>
In-Reply-To: <47496@nixpkgs.nixlore.dev>
References: <47496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47496#issuecomment-425571972
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47496&attempt_id=2e28126c-34f7-4058-b4cf-9cab08214d6b)

Attempted: exempi

Partial log (click to expand)
```
make[4]: Leaving directory '/private/tmp/nix-build-exempi-2.4.5.drv-0/exempi-2.4.5/exempi/tests'
make[3]: *** [Makefile:1042: check-TESTS] Error 2
make[3]: Leaving directory '/private/tmp/nix-build-exempi-2.4.5.drv-0/exempi-2.4.5/exempi/tests'
make[2]: *** [Makefile:1197: check-am] Error 2
make[2]: Leaving directory '/private/tmp/nix-build-exempi-2.4.5.drv-0/exempi-2.4.5/exempi/tests'
make[1]: *** [Makefile:742: check-recursive] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-exempi-2.4.5.drv-0/exempi-2.4.5/exempi'
make: *** [Makefile:441: check-recursive] Error 1
builder for '/nix/store/178zxsk9zf2vcig1rrzz533lwcx2wf9j-exempi-2.4.5.drv' failed with exit code 2
error: build of '/nix/store/178zxsk9zf2vcig1rrzz533lwcx2wf9j-exempi-2.4.5.drv' failed
```
