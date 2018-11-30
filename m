From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [18.09] trezord: 2.0.24 -> 2.0.25
Date: Fri, 30 Nov 2018 21:06:51 +0000
Message-ID: <51289.c443339565@nixpkgs.nixlore.dev>
In-Reply-To: <51289@nixpkgs.nixlore.dev>
References: <51289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51289#issuecomment-443339565
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51289&attempt_id=455aa6b7-e8aa-4202-9b72-e6287d2b0827)

Attempted: trezord

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/g4zdvj6gasjg0d8gyz30g6wgbx8ndg22-trezord-go-2.0.25-bin
shrinking /nix/store/g4zdvj6gasjg0d8gyz30g6wgbx8ndg22-trezord-go-2.0.25-bin/bin/trezord-go
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/g4zdvj6gasjg0d8gyz30g6wgbx8ndg22-trezord-go-2.0.25-bin/bin
patching script interpreter paths in /nix/store/g4zdvj6gasjg0d8gyz30g6wgbx8ndg22-trezord-go-2.0.25-bin
checking for references to /build in /nix/store/g4zdvj6gasjg0d8gyz30g6wgbx8ndg22-trezord-go-2.0.25-bin...
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
/nix/store/g4zdvj6gasjg0d8gyz30g6wgbx8ndg22-trezord-go-2.0.25-bin
```
