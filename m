From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unixODBCDrivers.psql: 09.05.0210 -> 10.01.0000
Date: Sun, 18 Mar 2018 15:34:56 +0000
Message-ID: <37325.c374008685@nixpkgs.nixlore.dev>
In-Reply-To: <37325@nixpkgs.nixlore.dev>
References: <37325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37325#issuecomment-374008685
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37325&attempt_id=e0b07f48-cb23-4875-98b1-02d04553c6cd)

Attempted: unixODBCDrivers.psql

Partial log (click to expand)
```
make[1]: Leaving directory '/build/psqlodbc-10.01.0000'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/8gg892j7bgc14lr59q4hpyx9n3nsakzs-psqlodbc-10.01.0000
shrinking /nix/store/8gg892j7bgc14lr59q4hpyx9n3nsakzs-psqlodbc-10.01.0000/lib/psqlodbca.so
shrinking /nix/store/8gg892j7bgc14lr59q4hpyx9n3nsakzs-psqlodbc-10.01.0000/lib/psqlodbcw.so
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/8gg892j7bgc14lr59q4hpyx9n3nsakzs-psqlodbc-10.01.0000/lib
patching script interpreter paths in /nix/store/8gg892j7bgc14lr59q4hpyx9n3nsakzs-psqlodbc-10.01.0000
checking for references to /build in /nix/store/8gg892j7bgc14lr59q4hpyx9n3nsakzs-psqlodbc-10.01.0000...
/nix/store/8gg892j7bgc14lr59q4hpyx9n3nsakzs-psqlodbc-10.01.0000
```
