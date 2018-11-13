From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jackett: 0.10.420 -> 0.10.434
Date: Tue, 13 Nov 2018 17:53:36 +0000
Message-ID: <50306.c438371169@nixpkgs.nixlore.dev>
In-Reply-To: <50306@nixpkgs.nixlore.dev>
References: <50306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50306#issuecomment-438371169
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50306&attempt_id=6abe5d5b-3d38-41ef-9cc6-59e6fe87db4b)

Attempted: jackett

Partial log (click to expand)
```
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/2v96yxfgdqqxsm3pyavrmflq0jzp5hjd-jackett-0.10.434
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2v96yxfgdqqxsm3pyavrmflq0jzp5hjd-jackett-0.10.434/bin
patching script interpreter paths in /nix/store/2v96yxfgdqqxsm3pyavrmflq0jzp5hjd-jackett-0.10.434
/nix/store/2v96yxfgdqqxsm3pyavrmflq0jzp5hjd-jackett-0.10.434/share/jackett-0.10.434/install_service_macos: interpreter directive changed from "/bin/bash" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/2v96yxfgdqqxsm3pyavrmflq0jzp5hjd-jackett-0.10.434...
/nix/store/2v96yxfgdqqxsm3pyavrmflq0jzp5hjd-jackett-0.10.434
```
