From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chuck: fix darwin build
Date: Sat, 17 Mar 2018 13:40:27 +0000
Message-ID: <37246.c373920882@nixpkgs.nixlore.dev>
In-Reply-To: <37246@nixpkgs.nixlore.dev>
References: <37246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37246#issuecomment-373920882
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37246&attempt_id=24ae93d9-0e8d-488c-ba7a-25ca79c41418)

Attempted: chuck

Partial log (click to expand)
```
make: Leaving directory '/build/chuck-1.3.5.2/src'
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/p2nqqpzaqz7sbnjsa1x4dcgkpl7z2cdi-chuck-1.3.5.2
shrinking /nix/store/p2nqqpzaqz7sbnjsa1x4dcgkpl7z2cdi-chuck-1.3.5.2/bin/chuck
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/p2nqqpzaqz7sbnjsa1x4dcgkpl7z2cdi-chuck-1.3.5.2/bin
patching script interpreter paths in /nix/store/p2nqqpzaqz7sbnjsa1x4dcgkpl7z2cdi-chuck-1.3.5.2
checking for references to /build in /nix/store/p2nqqpzaqz7sbnjsa1x4dcgkpl7z2cdi-chuck-1.3.5.2...
/nix/store/p2nqqpzaqz7sbnjsa1x4dcgkpl7z2cdi-chuck-1.3.5.2
```
