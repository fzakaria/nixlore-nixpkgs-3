From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker_compose : 1.18.0 -> 1.19.0
Date: Mon, 19 Feb 2018 08:14:43 +0000
Message-ID: <35128.c366615875@nixpkgs.nixlore.dev>
In-Reply-To: <35128@nixpkgs.nixlore.dev>
References: <35128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35128#issuecomment-366615875
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35128&attempt_id=472db3a4-0ca7-4ba3-88c5-86d1fe84efb7)

Partial log (click to expand)
```
Successfully installed docker-compose-1.19.0
/tmp/nix-build-docker-compose-1.19.0.drv-0/docker-compose-1.19.0
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/rjhwymrz856wmkkwgcl50h0sjpg8ywwh-docker-compose-1.19.0
strip is /nix/store/adidfx4pa7vmvby0gjqqmiwg2x49yr27-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/rjhwymrz856wmkkwgcl50h0sjpg8ywwh-docker-compose-1.19.0/lib  /nix/store/rjhwymrz856wmkkwgcl50h0sjpg8ywwh-docker-compose-1.19.0/bin 
patching script interpreter paths in /nix/store/rjhwymrz856wmkkwgcl50h0sjpg8ywwh-docker-compose-1.19.0
checking for references to /tmp/nix-build-docker-compose-1.19.0.drv-0 in /nix/store/rjhwymrz856wmkkwgcl50h0sjpg8ywwh-docker-compose-1.19.0...
wrapping `/nix/store/rjhwymrz856wmkkwgcl50h0sjpg8ywwh-docker-compose-1.19.0/bin/docker-compose'...
/nix/store/rjhwymrz856wmkkwgcl50h0sjpg8ywwh-docker-compose-1.19.0
```
