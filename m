From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tzdata: 2018e -> 2018g
Date: Fri, 02 Nov 2018 01:54:55 +0000
Message-ID: <49625.c435245965@nixpkgs.nixlore.dev>
In-Reply-To: <49625@nixpkgs.nixlore.dev>
References: <49625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49625#issuecomment-435245965
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49625&attempt_id=dff115df-f68d-447d-a710-5ecc20071791)

Attempted: tzdata

Partial log (click to expand)
```
gzipping man pages under /nix/store/qq1zsqqf3sxv1jav461qisj92zzh98rp-tzdata-2018g-man/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/qq1zsqqf3sxv1jav461qisj92zzh98rp-tzdata-2018g-man
checking for references to /build in /nix/store/qq1zsqqf3sxv1jav461qisj92zzh98rp-tzdata-2018g-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/w6bb81adv7nj1jw3sm6r0q497zddjgfs-tzdata-2018g-dev
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/w6bb81adv7nj1jw3sm6r0q497zddjgfs-tzdata-2018g-dev/lib
patching script interpreter paths in /nix/store/w6bb81adv7nj1jw3sm6r0q497zddjgfs-tzdata-2018g-dev
checking for references to /build in /nix/store/w6bb81adv7nj1jw3sm6r0q497zddjgfs-tzdata-2018g-dev...
/nix/store/pyrp6h3wqp7j3p2avfyj0py7x2gqpn3b-tzdata-2018g
```
