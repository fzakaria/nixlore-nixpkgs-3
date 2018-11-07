From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oidentd: 2.2.2 -> 2.3.1
Date: Wed, 07 Nov 2018 13:03:18 +0000
Message-ID: <49631.c436615756@nixpkgs.nixlore.dev>
In-Reply-To: <49631@nixpkgs.nixlore.dev>
References: <49631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49631#issuecomment-436615756
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49631&attempt_id=9919e8f6-e28a-4a74-b79f-53926772ea29)

Attempted: oidentd

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/2ahm2m3xnccf9q5p42ff440dpmd25rys-oidentd-2.3.1
shrinking /nix/store/2ahm2m3xnccf9q5p42ff440dpmd25rys-oidentd-2.3.1/sbin/oidentd
gzipping man pages under /nix/store/2ahm2m3xnccf9q5p42ff440dpmd25rys-oidentd-2.3.1/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2ahm2m3xnccf9q5p42ff440dpmd25rys-oidentd-2.3.1/sbin
patching script interpreter paths in /nix/store/2ahm2m3xnccf9q5p42ff440dpmd25rys-oidentd-2.3.1
checking for references to /build in /nix/store/2ahm2m3xnccf9q5p42ff440dpmd25rys-oidentd-2.3.1...
moving /nix/store/2ahm2m3xnccf9q5p42ff440dpmd25rys-oidentd-2.3.1/sbin/* to /nix/store/2ahm2m3xnccf9q5p42ff440dpmd25rys-oidentd-2.3.1/bin
/nix/store/2ahm2m3xnccf9q5p42ff440dpmd25rys-oidentd-2.3.1
```
