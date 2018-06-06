From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pmd: 6.3.0 -> 6.4.0
Date: Wed, 06 Jun 2018 05:28:40 +0000
Message-ID: <41529.c394944621@nixpkgs.nixlore.dev>
In-Reply-To: <41529@nixpkgs.nixlore.dev>
References: <41529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41529#issuecomment-394944621
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41529&attempt_id=7e69d3cf-acf9-4ef8-80ea-025cbb7120c3)

Attempted: pmd

Partial log (click to expand)
```
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/76dp3bafrx5wgp5jbh08s7l8mm9hvmlr-pmd-6.4.0
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/76dp3bafrx5wgp5jbh08s7l8mm9hvmlr-pmd-6.4.0/lib  /nix/store/76dp3bafrx5wgp5jbh08s7l8mm9hvmlr-pmd-6.4.0/bin
patching script interpreter paths in /nix/store/76dp3bafrx5wgp5jbh08s7l8mm9hvmlr-pmd-6.4.0
/nix/store/76dp3bafrx5wgp5jbh08s7l8mm9hvmlr-pmd-6.4.0/bin/run.sh: interpreter directive changed from "/bin/bash" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/76dp3bafrx5wgp5jbh08s7l8mm9hvmlr-pmd-6.4.0...
/nix/store/76dp3bafrx5wgp5jbh08s7l8mm9hvmlr-pmd-6.4.0
```
