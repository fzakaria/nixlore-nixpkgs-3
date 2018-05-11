From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dit: 0.4 -> 0.5
Date: Fri, 11 May 2018 19:16:54 +0000
Message-ID: <39505.c388460276@nixpkgs.nixlore.dev>
In-Reply-To: <39505@nixpkgs.nixlore.dev>
References: <39505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39505#issuecomment-388460276
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39505&attempt_id=dd86c9ed-512a-4dec-8f0c-980ef160afcd)

Attempted: dit

Partial log (click to expand)
```
make[2]: Leaving directory '/build/dit-0.5'
make[1]: Leaving directory '/build/dit-0.5'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/kdmb2nxdxdran85dc18rdbm9plidg9sj-dit-0.5
shrinking /nix/store/kdmb2nxdxdran85dc18rdbm9plidg9sj-dit-0.5/bin/dit
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/kdmb2nxdxdran85dc18rdbm9plidg9sj-dit-0.5/bin
patching script interpreter paths in /nix/store/kdmb2nxdxdran85dc18rdbm9plidg9sj-dit-0.5
checking for references to /build in /nix/store/kdmb2nxdxdran85dc18rdbm9plidg9sj-dit-0.5...
/nix/store/kdmb2nxdxdran85dc18rdbm9plidg9sj-dit-0.5
```
