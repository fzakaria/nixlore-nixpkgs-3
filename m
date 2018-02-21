From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mdbook: init at 0.1.3
Date: Wed, 21 Feb 2018 19:32:49 +0000
Message-ID: <35250.c367443478@nixpkgs.nixlore.dev>
In-Reply-To: <35250@nixpkgs.nixlore.dev>
References: <35250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35250#issuecomment-367443478
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35250&attempt_id=19cc3434-0071-46f4-b6dc-562d86dde2fe)

Partial log (click to expand)
```
cp: -r not specified; omitting directory 'target/release/native'
cp: -r not specified; omitting directory 'target/release/examples'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/8vjzb26m6x7nnxp6sj7gj39qhywp5d2g-mdbook-0.1.3
shrinking /nix/store/8vjzb26m6x7nnxp6sj7gj39qhywp5d2g-mdbook-0.1.3/bin/mdbook
strip is /nix/store/adidfx4pa7vmvby0gjqqmiwg2x49yr27-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/8vjzb26m6x7nnxp6sj7gj39qhywp5d2g-mdbook-0.1.3/bin 
patching script interpreter paths in /nix/store/8vjzb26m6x7nnxp6sj7gj39qhywp5d2g-mdbook-0.1.3
checking for references to /tmp/nix-build-mdbook-0.1.3.drv-0 in /nix/store/8vjzb26m6x7nnxp6sj7gj39qhywp5d2g-mdbook-0.1.3...
/nix/store/8vjzb26m6x7nnxp6sj7gj39qhywp5d2g-mdbook-0.1.3
```
