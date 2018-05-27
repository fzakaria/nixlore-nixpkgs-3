From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.keyrings-alt: 2.3 -> 3.1
Date: Sun, 27 May 2018 16:55:48 +0000
Message-ID: <41140.c392347112@nixpkgs.nixlore.dev>
In-Reply-To: <41140@nixpkgs.nixlore.dev>
References: <41140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41140#issuecomment-392347112
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41140&attempt_id=f37cb9d5-745f-459c-ad7d-ecb3a8d6ab9b)

Attempted: python2.pkgs.keyrings-alt, python3.pkgs.keyrings-alt

Partial log (click to expand)
```
Successfully installed keyrings.alt-3.1
/build/keyrings.alt-3.1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/rfisky0cv94nr6g18jkf7q690gjkhix3-python3.6-keyrings.alt-3.1
strip is /nix/store/92d2ifxcni4n3zx9s8wnkcjlvnx5ajlc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rfisky0cv94nr6g18jkf7q690gjkhix3-python3.6-keyrings.alt-3.1/lib
patching script interpreter paths in /nix/store/rfisky0cv94nr6g18jkf7q690gjkhix3-python3.6-keyrings.alt-3.1
checking for references to /build in /nix/store/rfisky0cv94nr6g18jkf7q690gjkhix3-python3.6-keyrings.alt-3.1...
/nix/store/r2ifdafag05c3qym4dhq6pi3f2jl9nbd-python2.7-keyrings.alt-3.1
/nix/store/rfisky0cv94nr6g18jkf7q690gjkhix3-python3.6-keyrings.alt-3.1
```
