From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.cftime: 1.0.1 -> 1.0.2.1
Date: Sun, 11 Nov 2018 00:59:46 +0000
Message-ID: <49991.c437634524@nixpkgs.nixlore.dev>
In-Reply-To: <49991@nixpkgs.nixlore.dev>
References: <49991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49991#issuecomment-437634524
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49991&attempt_id=8176ec1f-5315-4261-900b-73006c10dc86)

Attempted: python27Packages.cftime, python27Packages.netcdf4, python36Packages.boltztrap2, python36Packages.cftime, python36Packages.netcdf4

Partial log (click to expand)
```
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/lngwbiqn9mkhx2iifvyxzvh0p267rg29-python3.6-BoltzTraP2-18.9.1/lib  /nix/store/lngwbiqn9mkhx2iifvyxzvh0p267rg29-python3.6-BoltzTraP2-18.9.1/bin
patching script interpreter paths in /nix/store/lngwbiqn9mkhx2iifvyxzvh0p267rg29-python3.6-BoltzTraP2-18.9.1
checking for references to /build in /nix/store/lngwbiqn9mkhx2iifvyxzvh0p267rg29-python3.6-BoltzTraP2-18.9.1...
wrapping `/nix/store/lngwbiqn9mkhx2iifvyxzvh0p267rg29-python3.6-BoltzTraP2-18.9.1/bin/btp2'...
/nix/store/956fchk7kflgd3pngp3jnv35f4a6mk76-python2.7-cftime-1.0.2.1
/nix/store/d8m9avdigyg6i9vnyxi9g39v6v3jv4dc-python2.7-netCDF4-1.4.1
/nix/store/lngwbiqn9mkhx2iifvyxzvh0p267rg29-python3.6-BoltzTraP2-18.9.1
/nix/store/jkqpzmggl75jky8nm7wfm629arjm110i-python3.6-cftime-1.0.2.1
/nix/store/17vx9dyfpb2ix8vk4zwwzp7qrn5hg0qv-python3.6-netCDF4-1.4.1
```
