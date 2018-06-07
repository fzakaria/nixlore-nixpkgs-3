From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] check-mssql-health: init at 2.6.4.14
Date: Thu, 07 Jun 2018 06:40:05 +0000
Message-ID: <41617.c395310252@nixpkgs.nixlore.dev>
In-Reply-To: <41617@nixpkgs.nixlore.dev>
References: <41617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41617#issuecomment-395310252
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41617&attempt_id=bddf53bf-d34a-48e9-922a-259203b87211)

Attempted: check-mssql-health

Partial log (click to expand)
```
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/build/check_mssql_health-2.6.4.14'
make[1]: Leaving directory '/build/check_mssql_health-2.6.4.14'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/kd969bnk786y6469f758vw7c0fn6lwnn-check_mssql_health-2.6.4.14
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/kd969bnk786y6469f758vw7c0fn6lwnn-check_mssql_health-2.6.4.14/libexec  /nix/store/kd969bnk786y6469f758vw7c0fn6lwnn-check_mssql_health-2.6.4.14/bin
patching script interpreter paths in /nix/store/kd969bnk786y6469f758vw7c0fn6lwnn-check_mssql_health-2.6.4.14
checking for references to /build in /nix/store/kd969bnk786y6469f758vw7c0fn6lwnn-check_mssql_health-2.6.4.14...
/nix/store/kd969bnk786y6469f758vw7c0fn6lwnn-check_mssql_health-2.6.4.14
```
