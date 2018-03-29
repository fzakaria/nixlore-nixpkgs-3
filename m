From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mandoc: 1.13.4 -> 1.14.3
Date: Thu, 29 Mar 2018 22:07:04 +0000
Message-ID: <38078.c377387216@nixpkgs.nixlore.dev>
In-Reply-To: <38078@nixpkgs.nixlore.dev>
References: <38078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38078#issuecomment-377387216
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38078&attempt_id=e1db6e2a-7719-421f-b85e-cf48066d48db)

Attempted: mandoc

Partial log (click to expand)
```
unpacking source archive /nix/store/ilvj47x2dclvgwgqm8i0vx21qrs6yfck-mandoc-1.14.3.tar.gz
source root is mandoc-1.14.3
setting SOURCE_DATE_EPOCH to timestamp 1501936822 of file mandoc-1.14.3/tree.c
patching sources
configuring
configure flags: --prefix=/nix/store/9az9m22hp4dqbnb2fl0rrs92bh2wr47l-mandoc-1.14.3
config.log: writing...
env: 'make': No such file or directory
builder for '/nix/store/b6scrasy638awz1hz5npdky063v6f0kw-mandoc-1.14.3.drv' failed with exit code 127
error: build of '/nix/store/b6scrasy638awz1hz5npdky063v6f0kw-mandoc-1.14.3.drv' failed
```
