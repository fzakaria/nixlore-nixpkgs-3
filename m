From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tio: init at 1.30
Date: Thu, 10 May 2018 16:09:46 +0000
Message-ID: <40287.c388101850@nixpkgs.nixlore.dev>
In-Reply-To: <40287@nixpkgs.nixlore.dev>
References: <40287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40287#issuecomment-388101850
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40287&attempt_id=54c53664-921a-449b-881e-6945606373f7)

Attempted: tio

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/m5mg6rkn0ab707iz9xqi0bimia7infhi-tio-1.30
shrinking /nix/store/m5mg6rkn0ab707iz9xqi0bimia7infhi-tio-1.30/bin/tio
gzipping man pages under /nix/store/m5mg6rkn0ab707iz9xqi0bimia7infhi-tio-1.30/share/man/
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/m5mg6rkn0ab707iz9xqi0bimia7infhi-tio-1.30/bin
patching script interpreter paths in /nix/store/m5mg6rkn0ab707iz9xqi0bimia7infhi-tio-1.30
checking for references to /build in /nix/store/m5mg6rkn0ab707iz9xqi0bimia7infhi-tio-1.30...
/nix/store/m5mg6rkn0ab707iz9xqi0bimia7infhi-tio-1.30
```
