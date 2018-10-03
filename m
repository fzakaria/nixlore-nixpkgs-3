From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zeal: 0.6.0 -> 0.6.1
Date: Wed, 03 Oct 2018 07:49:55 +0000
Message-ID: <47710.c426543461@nixpkgs.nixlore.dev>
In-Reply-To: <47710@nixpkgs.nixlore.dev>
References: <47710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47710#issuecomment-426543461
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47710&attempt_id=30b48287-d766-452a-a9e7-24c098fffd58)

Attempted: zeal

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/h8w20mm3g8n2if4jicf5dd4mzfqxlsrq-zeal-0.6.1
shrinking /nix/store/h8w20mm3g8n2if4jicf5dd4mzfqxlsrq-zeal-0.6.1/bin/zeal
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/h8w20mm3g8n2if4jicf5dd4mzfqxlsrq-zeal-0.6.1/bin
patching script interpreter paths in /nix/store/h8w20mm3g8n2if4jicf5dd4mzfqxlsrq-zeal-0.6.1
checking for references to /build in /nix/store/h8w20mm3g8n2if4jicf5dd4mzfqxlsrq-zeal-0.6.1...
postPatchMkspecs
postPatchMkspecs
/nix/store/h8w20mm3g8n2if4jicf5dd4mzfqxlsrq-zeal-0.6.1
```
