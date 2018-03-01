From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exa: fix build on darwin
Date: Thu, 01 Mar 2018 17:43:20 +0000
Message-ID: <36179.c369671380@nixpkgs.nixlore.dev>
In-Reply-To: <36179@nixpkgs.nixlore.dev>
References: <36179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36179#issuecomment-369671380
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36179&attempt_id=ec32efaa-f530-4a39-b210-3a56eba5dc28)

Partial log (click to expand)
```
cp: -r not specified; omitting directory 'target/release/native'
cp: -r not specified; omitting directory 'target/release/deps'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/03zmyc9wkxynx44slk8sfvpvg8v0bd7l-exa-0.8.0
shrinking /nix/store/03zmyc9wkxynx44slk8sfvpvg8v0bd7l-exa-0.8.0/bin/exa
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/03zmyc9wkxynx44slk8sfvpvg8v0bd7l-exa-0.8.0/bin
patching script interpreter paths in /nix/store/03zmyc9wkxynx44slk8sfvpvg8v0bd7l-exa-0.8.0
checking for references to /build in /nix/store/03zmyc9wkxynx44slk8sfvpvg8v0bd7l-exa-0.8.0...
/nix/store/03zmyc9wkxynx44slk8sfvpvg8v0bd7l-exa-0.8.0
```
