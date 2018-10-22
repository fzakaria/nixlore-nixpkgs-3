From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensc: 0.18.0 -> 0.19.0
Date: Mon, 22 Oct 2018 22:07:24 +0000
Message-ID: <48813.c432007737@nixpkgs.nixlore.dev>
In-Reply-To: <48813@nixpkgs.nixlore.dev>
References: <48813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48813#issuecomment-432007737
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48813&attempt_id=3f44dfca-f6b5-4a24-b2fa-a0d3a7cc9243)

Attempted: opensc

Partial log (click to expand)
```
/nix/store/dzvbhkzfgwkq97ljkcvi4gs7vmflh6a0-coreutils-8.30/bin/mkdir: cannot create directory '/etc/bash_completion.d': Permission denied
make[3]: *** [Makefile:630: install-completionDATA] Error 1
make[3]: Leaving directory '/build/source/doc/tools'
make[2]: *** [Makefile:887: install-am] Error 2
make[2]: Leaving directory '/build/source/doc/tools'
make[1]: *** [Makefile:441: install-recursive] Error 1
make[1]: Leaving directory '/build/source/doc'
make: *** [Makefile:562: install-recursive] Error 1
builder for '/nix/store/r863p6s3imgmfvw475f85vnjlqpdhqh7-opensc-0.19.0.drv' failed with exit code 2
error: build of '/nix/store/r863p6s3imgmfvw475f85vnjlqpdhqh7-opensc-0.19.0.drv' failed
```
