From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netcdffortran: 4.4.3 -> 4.4.4
Date: Wed, 21 Mar 2018 02:35:53 +0000
Message-ID: <37519.c374818928@nixpkgs.nixlore.dev>
In-Reply-To: <37519@nixpkgs.nixlore.dev>
References: <37519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37519#issuecomment-374818928
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37519&attempt_id=ad1de558-2b0a-4f7f-a8da-9a702afe38c1)

Attempted: netcdffortran

Partial log (click to expand)
```
make[3]: Leaving directory '/private/tmp/nix-build-netcdf-fortran-4.4.4.drv-0/netcdf-fortran-4.4.4'
make[2]: Leaving directory '/private/tmp/nix-build-netcdf-fortran-4.4.4.drv-0/netcdf-fortran-4.4.4'
make[1]: Leaving directory '/private/tmp/nix-build-netcdf-fortran-4.4.4.drv-0/netcdf-fortran-4.4.4'
post-installation fixup
gzipping man pages under /nix/store/cnb7n1jyi7wrdnp7yybvqm5s0pv4lsfh-netcdf-fortran-4.4.4/share/man/
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/cnb7n1jyi7wrdnp7yybvqm5s0pv4lsfh-netcdf-fortran-4.4.4/lib  /nix/store/cnb7n1jyi7wrdnp7yybvqm5s0pv4lsfh-netcdf-fortran-4.4.4/bin
patching script interpreter paths in /nix/store/cnb7n1jyi7wrdnp7yybvqm5s0pv4lsfh-netcdf-fortran-4.4.4
/nix/store/cnb7n1jyi7wrdnp7yybvqm5s0pv4lsfh-netcdf-fortran-4.4.4/bin/nf-config: interpreter directive changed from " /bin/sh" to "/nix/store/8hdxjv3m14jgdnawi5l0mz2h59qkk2g9-bash-4.4-p19/bin/sh"
/nix/store/cnb7n1jyi7wrdnp7yybvqm5s0pv4lsfh-netcdf-fortran-4.4.4
```
