From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kail: 0.6.0 -> 0.7.0
Date: Fri, 28 Sep 2018 18:06:15 +0000
Message-ID: <47472.c425519904@nixpkgs.nixlore.dev>
In-Reply-To: <47472@nixpkgs.nixlore.dev>
References: <47472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47472#issuecomment-425519904
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47472&attempt_id=809dc401-9d46-4e7c-86b6-d22350ca664f)

Attempted: kail

Partial log (click to expand)
```
github.com/boz/kail/cmd/kail
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/mc6z7ln3h5yryllnd1c54xf2pzqj0dy6-kail-0.7.0-bin
shrinking /nix/store/mc6z7ln3h5yryllnd1c54xf2pzqj0dy6-kail-0.7.0-bin/bin/kail
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/mc6z7ln3h5yryllnd1c54xf2pzqj0dy6-kail-0.7.0-bin/bin
patching script interpreter paths in /nix/store/mc6z7ln3h5yryllnd1c54xf2pzqj0dy6-kail-0.7.0-bin
checking for references to /build in /nix/store/mc6z7ln3h5yryllnd1c54xf2pzqj0dy6-kail-0.7.0-bin...
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
```
