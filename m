From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osrm-backend: 5.18.0 -> 5.19.0
Date: Thu, 25 Oct 2018 15:21:30 +0000
Message-ID: <49108.c433093881@nixpkgs.nixlore.dev>
In-Reply-To: <49108@nixpkgs.nixlore.dev>
References: <49108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49108#issuecomment-433093881
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49108&attempt_id=a98b1887-6247-4867-bb02-9bd6a27917d3)

Attempted: osrm-backend

Partial log (click to expand)
```
shrinking /nix/store/jz75wmywkv6wn2sq32lr0j8l358b94q9-osrm-backend-5.19.0/bin/osrm-contract
shrinking /nix/store/jz75wmywkv6wn2sq32lr0j8l358b94q9-osrm-backend-5.19.0/bin/osrm-customize
shrinking /nix/store/jz75wmywkv6wn2sq32lr0j8l358b94q9-osrm-backend-5.19.0/bin/osrm-partition
shrinking /nix/store/jz75wmywkv6wn2sq32lr0j8l358b94q9-osrm-backend-5.19.0/bin/osrm-extract
shrinking /nix/store/jz75wmywkv6wn2sq32lr0j8l358b94q9-osrm-backend-5.19.0/bin/osrm-components
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jz75wmywkv6wn2sq32lr0j8l358b94q9-osrm-backend-5.19.0/lib  /nix/store/jz75wmywkv6wn2sq32lr0j8l358b94q9-osrm-backend-5.19.0/bin
patching script interpreter paths in /nix/store/jz75wmywkv6wn2sq32lr0j8l358b94q9-osrm-backend-5.19.0
checking for references to /build in /nix/store/jz75wmywkv6wn2sq32lr0j8l358b94q9-osrm-backend-5.19.0...
/nix/store/jz75wmywkv6wn2sq32lr0j8l358b94q9-osrm-backend-5.19.0
```
