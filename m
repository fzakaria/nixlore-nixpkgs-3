From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dyncall: init at 1.0
Date: Wed, 16 May 2018 15:49:45 +0000
Message-ID: <40596.c389569038@nixpkgs.nixlore.dev>
In-Reply-To: <40596@nixpkgs.nixlore.dev>
References: <40596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40596#issuecomment-389569038
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40596&attempt_id=c5ec2ecb-2eae-4994-a605-eaaba9b70827)

Attempted: dyncall

Partial log (click to expand)
```
cp libdynload_s.a /nix/store/npg604gdf12qrhavzvpdxh8yl6bd67n2-dyncall-1.0/lib
cp /build/dyncall-1.0/./dynload/dynload.h  /nix/store/npg604gdf12qrhavzvpdxh8yl6bd67n2-dyncall-1.0/include
make[1]: Leaving directory '/build/dyncall-1.0/dynload'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/npg604gdf12qrhavzvpdxh8yl6bd67n2-dyncall-1.0
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/npg604gdf12qrhavzvpdxh8yl6bd67n2-dyncall-1.0/lib
patching script interpreter paths in /nix/store/npg604gdf12qrhavzvpdxh8yl6bd67n2-dyncall-1.0
checking for references to /build in /nix/store/npg604gdf12qrhavzvpdxh8yl6bd67n2-dyncall-1.0...
/nix/store/npg604gdf12qrhavzvpdxh8yl6bd67n2-dyncall-1.0
```
