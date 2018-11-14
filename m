From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] termite: 13 -> 14
Date: Wed, 14 Nov 2018 18:49:43 +0000
Message-ID: <50358.c438774937@nixpkgs.nixlore.dev>
In-Reply-To: <50358@nixpkgs.nixlore.dev>
References: <50358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50358#issuecomment-438774937
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50358&attempt_id=51032d8b-1dc3-4a23-b877-01fe3f5380b6)

Attempted: termite

Partial log (click to expand)
```
gzipping man pages under /nix/store/z0gn4hlackd3bfn4gmw93qhq9l6h5y0d-termite-14/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/z0gn4hlackd3bfn4gmw93qhq9l6h5y0d-termite-14/bin
patching script interpreter paths in /nix/store/z0gn4hlackd3bfn4gmw93qhq9l6h5y0d-termite-14
checking for references to /build in /nix/store/z0gn4hlackd3bfn4gmw93qhq9l6h5y0d-termite-14...
shrinking RPATHs of ELF executables and libraries in /nix/store/3nbs2irj7wz95ja7ilhrdblg454rlyqr-termite-14-terminfo
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/3nbs2irj7wz95ja7ilhrdblg454rlyqr-termite-14-terminfo
checking for references to /build in /nix/store/3nbs2irj7wz95ja7ilhrdblg454rlyqr-termite-14-terminfo...
/nix/store/z0gn4hlackd3bfn4gmw93qhq9l6h5y0d-termite-14
```
