From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] testssl: 2.9.5-5 -> 2.9.5-6
Date: Sat, 08 Sep 2018 21:28:06 +0000
Message-ID: <46395.c419674008@nixpkgs.nixlore.dev>
In-Reply-To: <46395@nixpkgs.nixlore.dev>
References: <46395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46395#issuecomment-419674008
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46395&attempt_id=5c30416c-5522-49ba-ae01-ee9d3fa4769e)

Attempted: testssl

Partial log (click to expand)
```
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/dpdmb45zphgaqabvfdjk2lars60ysly7-testssl.sh-2.9.5-6
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/dpdmb45zphgaqabvfdjk2lars60ysly7-testssl.sh-2.9.5-6/bin
patching script interpreter paths in /nix/store/dpdmb45zphgaqabvfdjk2lars60ysly7-testssl.sh-2.9.5-6
/nix/store/dpdmb45zphgaqabvfdjk2lars60ysly7-testssl.sh-2.9.5-6/bin/.testssl.sh-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/dpdmb45zphgaqabvfdjk2lars60ysly7-testssl.sh-2.9.5-6...
/nix/store/dpdmb45zphgaqabvfdjk2lars60ysly7-testssl.sh-2.9.5-6
```
