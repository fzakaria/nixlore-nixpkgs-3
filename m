From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openspecfun: 0.4 -> 0.5.3
Date: Wed, 28 Feb 2018 02:37:53 +0000
Message-ID: <35942.c369101394@nixpkgs.nixlore.dev>
In-Reply-To: <35942@nixpkgs.nixlore.dev>
References: <35942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35942#issuecomment-369101394
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35942&attempt_id=bf905d75-a162-41fe-a00f-8249f0afd8d3)

Partial log (click to expand)
```
cp -a libopenspecfun.a /nix/store/yqsgs9hw8c3rdia75rswgk98lz3c52ih-openspecfun-0.5.3/lib/
cp -a Faddeeva/Faddeeva.h /nix/store/yqsgs9hw8c3rdia75rswgk98lz3c52ih-openspecfun-0.5.3/include
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/yqsgs9hw8c3rdia75rswgk98lz3c52ih-openspecfun-0.5.3
shrinking /nix/store/yqsgs9hw8c3rdia75rswgk98lz3c52ih-openspecfun-0.5.3/lib/libopenspecfun.so.1.3
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/yqsgs9hw8c3rdia75rswgk98lz3c52ih-openspecfun-0.5.3/lib 
patching script interpreter paths in /nix/store/yqsgs9hw8c3rdia75rswgk98lz3c52ih-openspecfun-0.5.3
checking for references to /tmp/nix-build-openspecfun-0.5.3.drv-0 in /nix/store/yqsgs9hw8c3rdia75rswgk98lz3c52ih-openspecfun-0.5.3...
/nix/store/yqsgs9hw8c3rdia75rswgk98lz3c52ih-openspecfun-0.5.3
```
