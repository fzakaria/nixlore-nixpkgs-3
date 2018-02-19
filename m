From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker_compose : 1.18.0 -> 1.19.0
Date: Mon, 19 Feb 2018 08:14:59 +0000
Message-ID: <35128.c366615932@nixpkgs.nixlore.dev>
In-Reply-To: <35128@nixpkgs.nixlore.dev>
References: <35128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35128#issuecomment-366615932
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35128&attempt_id=0fe8d6d2-aac9-42d8-8cc7-de9d220bbd70)

Partial log (click to expand)
```
Successfully installed docker-compose-1.19.0
/build/docker-compose-1.19.0
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/gd458kzm1v22jy58ijcr1m0jv9im9q6r-docker-compose-1.19.0
strip is /nix/store/skd6ix5ipkyhxzq7naylj4digawakl4j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/gd458kzm1v22jy58ijcr1m0jv9im9q6r-docker-compose-1.19.0/lib  /nix/store/gd458kzm1v22jy58ijcr1m0jv9im9q6r-docker-compose-1.19.0/bin
patching script interpreter paths in /nix/store/gd458kzm1v22jy58ijcr1m0jv9im9q6r-docker-compose-1.19.0
checking for references to /build in /nix/store/gd458kzm1v22jy58ijcr1m0jv9im9q6r-docker-compose-1.19.0...
wrapping `/nix/store/gd458kzm1v22jy58ijcr1m0jv9im9q6r-docker-compose-1.19.0/bin/docker-compose'...
/nix/store/gd458kzm1v22jy58ijcr1m0jv9im9q6r-docker-compose-1.19.0
```
