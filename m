From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sit: 0.4.0 -> 0.4.1
Date: Tue, 02 Oct 2018 08:48:23 +0000
Message-ID: <47643.c426197366@nixpkgs.nixlore.dev>
In-Reply-To: <47643@nixpkgs.nixlore.dev>
References: <47643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47643#issuecomment-426197366
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47643&attempt_id=00fe3686-009d-45e1-aa10-cab4d115abc9)

Attempted: sit

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/bj7xh0d55x4gv292g5047d9r6dfwzbg2-sit-0.4.1
shrinking /nix/store/bj7xh0d55x4gv292g5047d9r6dfwzbg2-sit-0.4.1/bin/sit
shrinking /nix/store/bj7xh0d55x4gv292g5047d9r6dfwzbg2-sit-0.4.1/bin/sit-web
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/bj7xh0d55x4gv292g5047d9r6dfwzbg2-sit-0.4.1/bin
patching script interpreter paths in /nix/store/bj7xh0d55x4gv292g5047d9r6dfwzbg2-sit-0.4.1
checking for references to /build in /nix/store/bj7xh0d55x4gv292g5047d9r6dfwzbg2-sit-0.4.1...
/nix/store/bj7xh0d55x4gv292g5047d9r6dfwzbg2-sit-0.4.1
```
