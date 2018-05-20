From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pari: 2.9.4 -> 2.9.5
Date: Sun, 20 May 2018 22:12:04 +0000
Message-ID: <40839.c390516771@nixpkgs.nixlore.dev>
In-Reply-To: <40839@nixpkgs.nixlore.dev>
References: <40839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40839#issuecomment-390516771
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40839&attempt_id=03e1e93c-b2b2-4c63-a1dd-6e8918944853)

Attempted: pari

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/18hjz56shfnp00r1pgslfy3zci2wk6m9-pari-2.9.5
shrinking /nix/store/18hjz56shfnp00r1pgslfy3zci2wk6m9-pari-2.9.5/lib/libpari-gmp-tls.so.2.9.5
shrinking /nix/store/18hjz56shfnp00r1pgslfy3zci2wk6m9-pari-2.9.5/bin/gp-2.9
gzipping man pages under /nix/store/18hjz56shfnp00r1pgslfy3zci2wk6m9-pari-2.9.5/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/18hjz56shfnp00r1pgslfy3zci2wk6m9-pari-2.9.5/lib  /nix/store/18hjz56shfnp00r1pgslfy3zci2wk6m9-pari-2.9.5/bin
patching script interpreter paths in /nix/store/18hjz56shfnp00r1pgslfy3zci2wk6m9-pari-2.9.5
/nix/store/18hjz56shfnp00r1pgslfy3zci2wk6m9-pari-2.9.5/share/pari/misc/gpflog: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/18hjz56shfnp00r1pgslfy3zci2wk6m9-pari-2.9.5/share/pari/misc/xgp: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/18hjz56shfnp00r1pgslfy3zci2wk6m9-pari-2.9.5...
```
