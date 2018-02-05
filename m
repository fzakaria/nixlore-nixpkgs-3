From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] assaultcube: init at official master branch , rev = "9f537b0876a39d7686e773040469fbb1417de18b"
Date: Mon, 05 Feb 2018 13:55:49 +0000
Message-ID: <34623.c363091241@nixpkgs.nixlore.dev>
In-Reply-To: <34623@nixpkgs.nixlore.dev>
References: <34623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34623#issuecomment-363091241
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34623&attempt_id=a1c350b9-0146-4157-bfba-36605c4fa85a)

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/mk02swyblq43wy6lx8yvdh0n1b6zvcz4-assaultcube
shrinking /nix/store/mk02swyblq43wy6lx8yvdh0n1b6zvcz4-assaultcube/bin/ac_server
shrinking /nix/store/mk02swyblq43wy6lx8yvdh0n1b6zvcz4-assaultcube/bin/ac_client
strip is /nix/store/5qj61lcvzlap87rf6blvf8p577d482bv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/mk02swyblq43wy6lx8yvdh0n1b6zvcz4-assaultcube/bin 
patching script interpreter paths in /nix/store/mk02swyblq43wy6lx8yvdh0n1b6zvcz4-assaultcube
checking for references to /tmp/nix-build-assaultcube.drv-0 in /nix/store/mk02swyblq43wy6lx8yvdh0n1b6zvcz4-assaultcube...
/nix/store/mk02swyblq43wy6lx8yvdh0n1b6zvcz4-assaultcube
```
