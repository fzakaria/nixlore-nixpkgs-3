From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diction: 1.11 -> 1.13
Date: Fri, 30 Mar 2018 04:00:37 +0000
Message-ID: <38099.c377439444@nixpkgs.nixlore.dev>
In-Reply-To: <38099@nixpkgs.nixlore.dev>
References: <38099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38099#issuecomment-377439444
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38099&attempt_id=f1e8963b-ca27-4641-a6a0-5d1e097629d9)

Attempted: diction

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ndirhzljgx9y9sfyfcpnhffk2vfbjy8l-diction-1.13
shrinking /nix/store/ndirhzljgx9y9sfyfcpnhffk2vfbjy8l-diction-1.13/bin/style
shrinking /nix/store/ndirhzljgx9y9sfyfcpnhffk2vfbjy8l-diction-1.13/bin/diction
gzipping man pages under /nix/store/ndirhzljgx9y9sfyfcpnhffk2vfbjy8l-diction-1.13/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/ndirhzljgx9y9sfyfcpnhffk2vfbjy8l-diction-1.13/bin
patching script interpreter paths in /nix/store/ndirhzljgx9y9sfyfcpnhffk2vfbjy8l-diction-1.13
checking for references to /build in /nix/store/ndirhzljgx9y9sfyfcpnhffk2vfbjy8l-diction-1.13...
/nix/store/ndirhzljgx9y9sfyfcpnhffk2vfbjy8l-diction-1.13
```
