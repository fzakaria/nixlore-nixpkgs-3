From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] babeld: 1.8.2 -> 1.8.3
Date: Thu, 04 Oct 2018 06:20:19 +0000
Message-ID: <47850.c426898645@nixpkgs.nixlore.dev>
In-Reply-To: <47850@nixpkgs.nixlore.dev>
References: <47850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47850#issuecomment-426898645
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47850&attempt_id=1b9b1c6f-1d2d-44a6-8a74-d75cccd50b51)

Attempted: babeld

Partial log (click to expand)
```
cp -f babeld.man /nix/store/p01rxcj3ggm3aic974kd2p2rnv4msc1z-babeld-1.8.3/share/man/man8/babeld.8
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/p01rxcj3ggm3aic974kd2p2rnv4msc1z-babeld-1.8.3
shrinking /nix/store/p01rxcj3ggm3aic974kd2p2rnv4msc1z-babeld-1.8.3/bin/babeld
gzipping man pages under /nix/store/p01rxcj3ggm3aic974kd2p2rnv4msc1z-babeld-1.8.3/share/man/
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/p01rxcj3ggm3aic974kd2p2rnv4msc1z-babeld-1.8.3/bin
patching script interpreter paths in /nix/store/p01rxcj3ggm3aic974kd2p2rnv4msc1z-babeld-1.8.3
checking for references to /build in /nix/store/p01rxcj3ggm3aic974kd2p2rnv4msc1z-babeld-1.8.3...
/nix/store/p01rxcj3ggm3aic974kd2p2rnv4msc1z-babeld-1.8.3
```
