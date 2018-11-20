From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Go cross compilation
Date: Tue, 20 Nov 2018 16:12:41 +0000
Message-ID: <50835.c440330387@nixpkgs.nixlore.dev>
In-Reply-To: <50835@nixpkgs.nixlore.dev>
References: <50835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50835#issuecomment-440330387
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50835&attempt_id=3a03c318-bf6d-437b-84b6-e3eff4d46760)

Attempted: pkgsCross.aarch64-multiplatform.blsd

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/bdly96h5fp1yhmalzi83wq7vs58zvi2n-blsd-2017-07-27-bin
shrinking /nix/store/bdly96h5fp1yhmalzi83wq7vs58zvi2n-blsd-2017-07-27-bin/bin/blsd
strip is /nix/store/6dpnd5aniypn8124mmy8f88s4mq2zl07-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/bdly96h5fp1yhmalzi83wq7vs58zvi2n-blsd-2017-07-27-bin/bin
patching script interpreter paths in /nix/store/bdly96h5fp1yhmalzi83wq7vs58zvi2n-blsd-2017-07-27-bin
checking for references to /build in /nix/store/bdly96h5fp1yhmalzi83wq7vs58zvi2n-blsd-2017-07-27-bin...
strip is /nix/store/6dpnd5aniypn8124mmy8f88s4mq2zl07-binutils-2.30/bin/strip
/nix/store/bdly96h5fp1yhmalzi83wq7vs58zvi2n-blsd-2017-07-27-bin
```
