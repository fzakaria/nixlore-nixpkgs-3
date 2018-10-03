From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iptables: 1.6.2 -> 1.8.0
Date: Wed, 03 Oct 2018 17:23:56 +0000
Message-ID: <47780.c426723696@nixpkgs.nixlore.dev>
In-Reply-To: <47780@nixpkgs.nixlore.dev>
References: <47780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47780#issuecomment-426723696
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47780&attempt_id=660629d4-9e57-4bee-b515-5b483dd50bdc)

Attempted: iptables

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/pw7ysx59yl123xijw3q5xq6z36a07hf1-iptables-1.8.0/lib  /nix/store/pw7ysx59yl123xijw3q5xq6z36a07hf1-iptables-1.8.0/bin  /nix/store/pw7ysx59yl123xijw3q5xq6z36a07hf1-iptables-1.8.0/sbin
patching script interpreter paths in /nix/store/pw7ysx59yl123xijw3q5xq6z36a07hf1-iptables-1.8.0
checking for references to /build in /nix/store/pw7ysx59yl123xijw3q5xq6z36a07hf1-iptables-1.8.0...
moving /nix/store/pw7ysx59yl123xijw3q5xq6z36a07hf1-iptables-1.8.0/sbin/* to /nix/store/pw7ysx59yl123xijw3q5xq6z36a07hf1-iptables-1.8.0/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/ahds4d6y7i2mxv32zznnx2jjwl15k51k-iptables-1.8.0-dev
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ahds4d6y7i2mxv32zznnx2jjwl15k51k-iptables-1.8.0-dev/lib
patching script interpreter paths in /nix/store/ahds4d6y7i2mxv32zznnx2jjwl15k51k-iptables-1.8.0-dev
checking for references to /build in /nix/store/ahds4d6y7i2mxv32zznnx2jjwl15k51k-iptables-1.8.0-dev...
/nix/store/pw7ysx59yl123xijw3q5xq6z36a07hf1-iptables-1.8.0
```
