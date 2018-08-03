From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginxMainline: 1.15.1 -> 1.15.2
Date: Fri, 03 Aug 2018 22:37:30 +0000
Message-ID: <44431.c410393632@nixpkgs.nixlore.dev>
In-Reply-To: <44431@nixpkgs.nixlore.dev>
References: <44431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44431#issuecomment-410393632
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44431&attempt_id=0c54c301-74c6-435e-99f2-213a861f6bc4)

Attempted: nginxMainline

Partial log (click to expand)
```
        || mkdir -p '/nix/store/57gwpzs7ff13ssbq7fn5m7llhjwkp1b8-nginx-1.15.2/logs'
make[1]: Leaving directory '/build/nginx-1.15.2'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/57gwpzs7ff13ssbq7fn5m7llhjwkp1b8-nginx-1.15.2
shrinking /nix/store/57gwpzs7ff13ssbq7fn5m7llhjwkp1b8-nginx-1.15.2/bin/nginx
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/57gwpzs7ff13ssbq7fn5m7llhjwkp1b8-nginx-1.15.2/bin
patching script interpreter paths in /nix/store/57gwpzs7ff13ssbq7fn5m7llhjwkp1b8-nginx-1.15.2
checking for references to /build in /nix/store/57gwpzs7ff13ssbq7fn5m7llhjwkp1b8-nginx-1.15.2...
/nix/store/57gwpzs7ff13ssbq7fn5m7llhjwkp1b8-nginx-1.15.2
```
