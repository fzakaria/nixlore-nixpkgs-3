From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] check-mssql-health: init at 2.6.4.14
Date: Thu, 07 Jun 2018 06:39:37 +0000
Message-ID: <41617.c395310166@nixpkgs.nixlore.dev>
In-Reply-To: <41617@nixpkgs.nixlore.dev>
References: <41617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41617#issuecomment-395310166
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41617&attempt_id=b7d19c17-7066-4678-bf3d-05db919027d9)

Attempted: check-mssql-health

Partial log (click to expand)
```
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/build/check_mssql_health-2.6.4.14'
make[1]: Leaving directory '/build/check_mssql_health-2.6.4.14'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/2qk859yxwndp8va62w01a1h8r14mpdl8-check_mssql_health-2.6.4.14
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2qk859yxwndp8va62w01a1h8r14mpdl8-check_mssql_health-2.6.4.14/libexec  /nix/store/2qk859yxwndp8va62w01a1h8r14mpdl8-check_mssql_health-2.6.4.14/bin
patching script interpreter paths in /nix/store/2qk859yxwndp8va62w01a1h8r14mpdl8-check_mssql_health-2.6.4.14
checking for references to /build in /nix/store/2qk859yxwndp8va62w01a1h8r14mpdl8-check_mssql_health-2.6.4.14...
/nix/store/2qk859yxwndp8va62w01a1h8r14mpdl8-check_mssql_health-2.6.4.14
```
