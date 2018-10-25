From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyo3-pack: init at 0.3.8
Date: Thu, 25 Oct 2018 14:45:31 +0000
Message-ID: <46754.c433079756@nixpkgs.nixlore.dev>
In-Reply-To: <46754@nixpkgs.nixlore.dev>
References: <46754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46754#issuecomment-433079756
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46754&attempt_id=c7aa1d76-7b68-41e0-958b-0208ced2db3c)

Attempted: pyo3-pack

Partial log (click to expand)
```
    Finished release [optimized] target(s) in 2m 10s
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/rhb6r9cy4pm923mmc5cg9y5zjkv411a9-pyo3-pack-0.3.8
shrinking /nix/store/rhb6r9cy4pm923mmc5cg9y5zjkv411a9-pyo3-pack-0.3.8/bin/pyo3-pack
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rhb6r9cy4pm923mmc5cg9y5zjkv411a9-pyo3-pack-0.3.8/bin
patching script interpreter paths in /nix/store/rhb6r9cy4pm923mmc5cg9y5zjkv411a9-pyo3-pack-0.3.8
checking for references to /build in /nix/store/rhb6r9cy4pm923mmc5cg9y5zjkv411a9-pyo3-pack-0.3.8...
/nix/store/rhb6r9cy4pm923mmc5cg9y5zjkv411a9-pyo3-pack-0.3.8
```
