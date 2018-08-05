From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logrotate: make mailutils overridable
Date: Sun, 05 Aug 2018 20:15:49 +0000
Message-ID: <44504.c410544953@nixpkgs.nixlore.dev>
In-Reply-To: <44504@nixpkgs.nixlore.dev>
References: <44504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44504#issuecomment-410544953
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44504&attempt_id=ccffa6ec-72c0-4de7-8489-12a09a14f961)

Attempted: logrotate

Partial log (click to expand)
```
make[3]: *** [Makefile:1119: check-am] Error 2
make[3]: Leaving directory '/build/mailutils-3.2/mail/tests'
make[2]: *** [Makefile:1376: check-recursive] Error 1
make[2]: Leaving directory '/build/mailutils-3.2/mail'
make[1]: *** [Makefile:1165: check-recursive] Error 1
make[1]: Leaving directory '/build/mailutils-3.2'
make: *** [Makefile:1464: check] Error 2
builder for '/nix/store/pzvy49xj6jd7qngn2gbvzz3ajf3zc9am-mailutils-3.2.drv' failed with exit code 2
cannot build derivation '/nix/store/vdbbp00d2j6a94mqd8rrxpazybjmhs98-logrotate-3.14.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/vdbbp00d2j6a94mqd8rrxpazybjmhs98-logrotate-3.14.0.drv' failed
```
