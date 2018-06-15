From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.pkgs.pythonix: 0.1.0 -> 0.1.1
Date: Fri, 15 Jun 2018 17:08:27 +0000
Message-ID: <42065.c397684982@nixpkgs.nixlore.dev>
In-Reply-To: <42065@nixpkgs.nixlore.dev>
References: <42065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42065#issuecomment-397684982
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42065&attempt_id=45e859e0-d66b-4f52-8728-d3e101c3a18d)

Attempted: python3.pkgs.pythonix

Partial log (click to expand)
```
[0/1] Installing files.
Installing src/nix.so to /nix/store/vhnd3310gp26b09bwh8w2ssg4wb5f7jd-pythonix-0.1.4/lib/python3.6/site-packages/nix.so
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/vhnd3310gp26b09bwh8w2ssg4wb5f7jd-pythonix-0.1.4
shrinking /nix/store/vhnd3310gp26b09bwh8w2ssg4wb5f7jd-pythonix-0.1.4/lib/python3.6/site-packages/nix.so
strip is /nix/store/min150lkigznaayzpwvf8d4jdl1dqvx6-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vhnd3310gp26b09bwh8w2ssg4wb5f7jd-pythonix-0.1.4/lib
patching script interpreter paths in /nix/store/vhnd3310gp26b09bwh8w2ssg4wb5f7jd-pythonix-0.1.4
checking for references to /build in /nix/store/vhnd3310gp26b09bwh8w2ssg4wb5f7jd-pythonix-0.1.4...
/nix/store/vhnd3310gp26b09bwh8w2ssg4wb5f7jd-pythonix-0.1.4
```
