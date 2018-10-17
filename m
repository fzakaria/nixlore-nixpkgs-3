From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boehmgc: 7.6.8 -> 8.0.0
Date: Wed, 17 Oct 2018 20:35:07 +0000
Message-ID: <48560.c430779211@nixpkgs.nixlore.dev>
In-Reply-To: <48560@nixpkgs.nixlore.dev>
References: <48560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48560#issuecomment-430779211
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48560&attempt_id=271ae213-c032-425d-ac95-95eb3c140202)

Attempted: boehmgc

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/n22bjw87izsgx5idw2pyzxc84zkj1mwk-boehm-gc-8.0.0-dev
patching script interpreter paths in /nix/store/n22bjw87izsgx5idw2pyzxc84zkj1mwk-boehm-gc-8.0.0-dev
checking for references to /build in /nix/store/n22bjw87izsgx5idw2pyzxc84zkj1mwk-boehm-gc-8.0.0-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/81zbvc53mwrylb1d0mk9619jlkljgzwm-boehm-gc-8.0.0-doc
patching script interpreter paths in /nix/store/81zbvc53mwrylb1d0mk9619jlkljgzwm-boehm-gc-8.0.0-doc
checking for references to /build in /nix/store/81zbvc53mwrylb1d0mk9619jlkljgzwm-boehm-gc-8.0.0-doc...
shrinking RPATHs of ELF executables and libraries in /nix/store/i23j6vs3w7mg2msq2d03qdzm4h99p8v8-boehm-gc-8.0.0-debug
patching script interpreter paths in /nix/store/i23j6vs3w7mg2msq2d03qdzm4h99p8v8-boehm-gc-8.0.0-debug
checking for references to /build in /nix/store/i23j6vs3w7mg2msq2d03qdzm4h99p8v8-boehm-gc-8.0.0-debug...
/nix/store/fabghpx6vmr7hmz60klw3y4brx7gjzsf-boehm-gc-8.0.0
```
