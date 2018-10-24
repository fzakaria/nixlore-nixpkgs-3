From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.ipyparallel: 6.2.2 -> 6.2.3
Date: Wed, 24 Oct 2018 13:52:52 +0000
Message-ID: <49013.c432665684@nixpkgs.nixlore.dev>
In-Reply-To: <49013@nixpkgs.nixlore.dev>
References: <49013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49013#issuecomment-432665684
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49013&attempt_id=8307e173-c918-4e5d-89a1-f8e300f32f3b)

Attempted: python36Packages.ipyparallel

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ybw5h6v1yslablmac9gakli9w5z8y37h-python3.6-ipyparallel-6.2.3
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ybw5h6v1yslablmac9gakli9w5z8y37h-python3.6-ipyparallel-6.2.3/lib  /nix/store/ybw5h6v1yslablmac9gakli9w5z8y37h-python3.6-ipyparallel-6.2.3/bin
patching script interpreter paths in /nix/store/ybw5h6v1yslablmac9gakli9w5z8y37h-python3.6-ipyparallel-6.2.3
checking for references to /build in /nix/store/ybw5h6v1yslablmac9gakli9w5z8y37h-python3.6-ipyparallel-6.2.3...
wrapping `/nix/store/ybw5h6v1yslablmac9gakli9w5z8y37h-python3.6-ipyparallel-6.2.3/bin/ipengine'...
wrapping `/nix/store/ybw5h6v1yslablmac9gakli9w5z8y37h-python3.6-ipyparallel-6.2.3/bin/ipcontroller'...
wrapping `/nix/store/ybw5h6v1yslablmac9gakli9w5z8y37h-python3.6-ipyparallel-6.2.3/bin/ipcluster'...
/nix/store/ybw5h6v1yslablmac9gakli9w5z8y37h-python3.6-ipyparallel-6.2.3
```
