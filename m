From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensc: 0.18.0 -> 0.19.0
Date: Mon, 22 Oct 2018 22:08:54 +0000
Message-ID: <48813.c432008174@nixpkgs.nixlore.dev>
In-Reply-To: <48813@nixpkgs.nixlore.dev>
References: <48813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48813#issuecomment-432008174
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48813&attempt_id=589bf8e4-55c2-4952-a871-a519622acdd3)

Attempted: opensc

Partial log (click to expand)
```
/nix/store/5s4072bfj6q40mhw5hgb8y4lbmgwrbga-coreutils-8.30/bin/mkdir: cannot create directory '/etc/bash_completion.d': Permission denied
make[3]: *** [Makefile:630: install-completionDATA] Error 1
make[3]: Leaving directory '/build/source/doc/tools'
make[2]: *** [Makefile:887: install-am] Error 2
make[2]: Leaving directory '/build/source/doc/tools'
make[1]: *** [Makefile:441: install-recursive] Error 1
make[1]: Leaving directory '/build/source/doc'
make: *** [Makefile:562: install-recursive] Error 1
builder for '/nix/store/cc28fifq540vq7dj48ba1msv2yxl35ls-opensc-0.19.0.drv' failed with exit code 2
error: build of '/nix/store/cc28fifq540vq7dj48ba1msv2yxl35ls-opensc-0.19.0.drv' failed
```
