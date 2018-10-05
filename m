From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] envsubst: init at 1.1.0
Date: Fri, 05 Oct 2018 06:56:31 +0000
Message-ID: <47693.c427264985@nixpkgs.nixlore.dev>
In-Reply-To: <47693@nixpkgs.nixlore.dev>
References: <47693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47693#issuecomment-427264985
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47693&attempt_id=7ec7c80c-6dfb-4c81-ac41-c3ccace247d6)

Attempted: envsubst

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/ymx2k3anxk8s46gbkgs4rk8r1fyx3iik-envsubst-1.1.0-bin
shrinking /nix/store/ymx2k3anxk8s46gbkgs4rk8r1fyx3iik-envsubst-1.1.0-bin/bin/envsubst
cannot find section .dynamic
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ymx2k3anxk8s46gbkgs4rk8r1fyx3iik-envsubst-1.1.0-bin/bin
patching script interpreter paths in /nix/store/ymx2k3anxk8s46gbkgs4rk8r1fyx3iik-envsubst-1.1.0-bin
checking for references to /build in /nix/store/ymx2k3anxk8s46gbkgs4rk8r1fyx3iik-envsubst-1.1.0-bin...
cannot find section .dynamic
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
/nix/store/ymx2k3anxk8s46gbkgs4rk8r1fyx3iik-envsubst-1.1.0-bin
```
