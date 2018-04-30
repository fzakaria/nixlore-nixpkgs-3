From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uget-integrator: init at 1.0.0
Date: Mon, 30 Apr 2018 03:04:27 +0000
Message-ID: <39701.c385305461@nixpkgs.nixlore.dev>
In-Reply-To: <39701@nixpkgs.nixlore.dev>
References: <39701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39701#issuecomment-385305461
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39701&attempt_id=9ccfe541-598c-4919-9d54-351ec3e2439b)

Attempted: uget-integrator

Partial log (click to expand)
```
no Makefile, doing nothing
installing
wrapping `/nix/store/8hbn9rap946r0wx70ssnsn3id46pal1n-uget-integrator-1.0.0/bin/uget-integrator'...
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/8hbn9rap946r0wx70ssnsn3id46pal1n-uget-integrator-1.0.0
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8hbn9rap946r0wx70ssnsn3id46pal1n-uget-integrator-1.0.0/lib  /nix/store/8hbn9rap946r0wx70ssnsn3id46pal1n-uget-integrator-1.0.0/bin
patching script interpreter paths in /nix/store/8hbn9rap946r0wx70ssnsn3id46pal1n-uget-integrator-1.0.0
checking for references to /build in /nix/store/8hbn9rap946r0wx70ssnsn3id46pal1n-uget-integrator-1.0.0...
/nix/store/8hbn9rap946r0wx70ssnsn3id46pal1n-uget-integrator-1.0.0
```
