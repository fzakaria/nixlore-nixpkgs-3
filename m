From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netcdf: 4.6.0 -> 4.6.1
Date: Wed, 21 Mar 2018 02:20:04 +0000
Message-ID: <37518.c374817117@nixpkgs.nixlore.dev>
In-Reply-To: <37518@nixpkgs.nixlore.dev>
References: <37518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37518#issuecomment-374817117
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37518&attempt_id=8f318a9a-378a-4595-bf90-44c7aedd8f60)

Attempted: netcdf

Partial log (click to expand)
```

make[3]: Leaving directory '/private/tmp/nix-build-netcdf-4.6.1.drv-0/netcdf-4.6.1'
make[2]: Leaving directory '/private/tmp/nix-build-netcdf-4.6.1.drv-0/netcdf-4.6.1'
make[1]: Leaving directory '/private/tmp/nix-build-netcdf-4.6.1.drv-0/netcdf-4.6.1'
post-installation fixup
gzipping man pages under /nix/store/v8407ssy7227jhgq2fah6l4hva4mvmfh-netcdf-4.6.1/share/man/
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/v8407ssy7227jhgq2fah6l4hva4mvmfh-netcdf-4.6.1/lib  /nix/store/v8407ssy7227jhgq2fah6l4hva4mvmfh-netcdf-4.6.1/bin
patching script interpreter paths in /nix/store/v8407ssy7227jhgq2fah6l4hva4mvmfh-netcdf-4.6.1
/nix/store/v8407ssy7227jhgq2fah6l4hva4mvmfh-netcdf-4.6.1/bin/nc-config: interpreter directive changed from " /bin/sh" to "/nix/store/8hdxjv3m14jgdnawi5l0mz2h59qkk2g9-bash-4.4-p19/bin/sh"
```
