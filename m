From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libinput: 0.12.0 -> 0.12.1
Date: Thu, 04 Oct 2018 16:18:27 +0000
Message-ID: <47870.c427080555@nixpkgs.nixlore.dev>
In-Reply-To: <47870@nixpkgs.nixlore.dev>
References: <47870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47870#issuecomment-427080555
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47870&attempt_id=6bba1a8c-1d1e-465c-889a-626241ec50e0)

Attempted: libinput

Partial log (click to expand)
```
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/k188n3hzbqqmzd40s57zxkgarjq5f74z-libinput-1.12.1/lib
patching script interpreter paths in /nix/store/k188n3hzbqqmzd40s57zxkgarjq5f74z-libinput-1.12.1
checking for references to /build in /nix/store/k188n3hzbqqmzd40s57zxkgarjq5f74z-libinput-1.12.1...
shrinking RPATHs of ELF executables and libraries in /nix/store/si5cjfkl5xln3n0z0ygxxs4x3k7gg5r8-libinput-1.12.1-dev
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/si5cjfkl5xln3n0z0ygxxs4x3k7gg5r8-libinput-1.12.1-dev/lib
patching script interpreter paths in /nix/store/si5cjfkl5xln3n0z0ygxxs4x3k7gg5r8-libinput-1.12.1-dev
checking for references to /build in /nix/store/si5cjfkl5xln3n0z0ygxxs4x3k7gg5r8-libinput-1.12.1-dev...
/nix/store/1vr0ln1vxkh9gnn4zsy8hckvjd2pqzh7-libinput-1.12.1-bin
```
