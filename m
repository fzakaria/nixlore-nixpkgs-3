From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zziplib: 0.13.68 -> 0.13.69
Date: Fri, 30 Mar 2018 16:05:18 +0000
Message-ID: <38123.c377558031@nixpkgs.nixlore.dev>
In-Reply-To: <38123@nixpkgs.nixlore.dev>
References: <38123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38123#issuecomment-377558031
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38123&attempt_id=b09de3cc-865a-482e-a724-bbec03894aef)

Attempted: zziplib

Partial log (click to expand)
```
shrinking /nix/store/sap0j2jl24r404rxk6bcc5xzqi9vvj0k-zziplib-0.13.69/lib/libzzipwrap-0.so.13.0.69
shrinking /nix/store/sap0j2jl24r404rxk6bcc5xzqi9vvj0k-zziplib-0.13.69/lib/libzzipfseeko-0.so.13.0.69
shrinking /nix/store/sap0j2jl24r404rxk6bcc5xzqi9vvj0k-zziplib-0.13.69/lib/libzzipmmapped-0.so.13.0.69
shrinking /nix/store/sap0j2jl24r404rxk6bcc5xzqi9vvj0k-zziplib-0.13.69/lib/libzzip-0.so.13.0.69
gzipping man pages under /nix/store/sap0j2jl24r404rxk6bcc5xzqi9vvj0k-zziplib-0.13.69/share/man/
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/sap0j2jl24r404rxk6bcc5xzqi9vvj0k-zziplib-0.13.69/lib  /nix/store/sap0j2jl24r404rxk6bcc5xzqi9vvj0k-zziplib-0.13.69/bin
patching script interpreter paths in /nix/store/sap0j2jl24r404rxk6bcc5xzqi9vvj0k-zziplib-0.13.69
checking for references to /build in /nix/store/sap0j2jl24r404rxk6bcc5xzqi9vvj0k-zziplib-0.13.69...
/nix/store/sap0j2jl24r404rxk6bcc5xzqi9vvj0k-zziplib-0.13.69
```
