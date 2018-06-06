From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logcheck: 1.3.18 -> 1.3.19
Date: Wed, 06 Jun 2018 07:50:29 +0000
Message-ID: <41542.c394975162@nixpkgs.nixlore.dev>
In-Reply-To: <41542@nixpkgs.nixlore.dev>
References: <41542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41542#issuecomment-394975162
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41542&attempt_id=c96afc24-d7df-4d94-a4bf-ee135e4b8bb1)

Attempted: logcheck

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/vc960diklqg2iza6ssjdlnx9hbzrnas0-logcheck-1.3.19
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vc960diklqg2iza6ssjdlnx9hbzrnas0-logcheck-1.3.19/bin  /nix/store/vc960diklqg2iza6ssjdlnx9hbzrnas0-logcheck-1.3.19/sbin
patching script interpreter paths in /nix/store/vc960diklqg2iza6ssjdlnx9hbzrnas0-logcheck-1.3.19
/nix/store/vc960diklqg2iza6ssjdlnx9hbzrnas0-logcheck-1.3.19/bin/logcheck-test: interpreter directive changed from "/bin/sh" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/sh"
/nix/store/vc960diklqg2iza6ssjdlnx9hbzrnas0-logcheck-1.3.19/sbin/logcheck: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/vc960diklqg2iza6ssjdlnx9hbzrnas0-logcheck-1.3.19...
moving /nix/store/vc960diklqg2iza6ssjdlnx9hbzrnas0-logcheck-1.3.19/sbin/* to /nix/store/vc960diklqg2iza6ssjdlnx9hbzrnas0-logcheck-1.3.19/bin
/nix/store/vc960diklqg2iza6ssjdlnx9hbzrnas0-logcheck-1.3.19
```
