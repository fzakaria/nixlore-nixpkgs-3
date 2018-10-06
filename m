From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Introduce hardware/bladeRF module
Date: Sat, 06 Oct 2018 03:38:06 +0000
Message-ID: <47297.c427542679@nixpkgs.nixlore.dev>
In-Reply-To: <47297@nixpkgs.nixlore.dev>
References: <47297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47297#issuecomment-427542679
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47297&attempt_id=ade13381-734a-4442-8654-acb77540a296)

Attempted: libbladeRF

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/6n45kvydrlmv4ffind31sn1anqp5nd32-libbladeRF-2.0.2
shrinking /nix/store/6n45kvydrlmv4ffind31sn1anqp5nd32-libbladeRF-2.0.2/bin/bladeRF-fsk
shrinking /nix/store/6n45kvydrlmv4ffind31sn1anqp5nd32-libbladeRF-2.0.2/bin/bladeRF-cli
shrinking /nix/store/6n45kvydrlmv4ffind31sn1anqp5nd32-libbladeRF-2.0.2/lib/libbladeRF.so.2
gzipping man pages under /nix/store/6n45kvydrlmv4ffind31sn1anqp5nd32-libbladeRF-2.0.2/share/man/
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6n45kvydrlmv4ffind31sn1anqp5nd32-libbladeRF-2.0.2/lib  /nix/store/6n45kvydrlmv4ffind31sn1anqp5nd32-libbladeRF-2.0.2/bin
patching script interpreter paths in /nix/store/6n45kvydrlmv4ffind31sn1anqp5nd32-libbladeRF-2.0.2
checking for references to /build in /nix/store/6n45kvydrlmv4ffind31sn1anqp5nd32-libbladeRF-2.0.2...
/nix/store/6n45kvydrlmv4ffind31sn1anqp5nd32-libbladeRF-2.0.2
```
