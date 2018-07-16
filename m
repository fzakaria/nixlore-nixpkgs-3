From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] idris: Recurse into attrs, fix build and remove unneeded overrides
Date: Mon, 16 Jul 2018 15:22:33 +0000
Message-ID: <43444.c405284406@nixpkgs.nixlore.dev>
In-Reply-To: <43444@nixpkgs.nixlore.dev>
References: <43444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43444#issuecomment-405284406
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43444&attempt_id=4ead6e63-c88a-459d-ab2b-a99a72fa0b30)

Attempted: idris

Partial log (click to expand)
```
post-installation fixup
moving /nix/store/6kyaw6cjsa91zlmn3pyhirmsxcflz60x-idris-base-1.3.0/doc to /nix/store/6kyaw6cjsa91zlmn3pyhirmsxcflz60x-idris-base-1.3.0/share/doc
shrinking RPATHs of ELF executables and libraries in /nix/store/6kyaw6cjsa91zlmn3pyhirmsxcflz60x-idris-base-1.3.0
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/6kyaw6cjsa91zlmn3pyhirmsxcflz60x-idris-base-1.3.0
checking for references to /build in /nix/store/6kyaw6cjsa91zlmn3pyhirmsxcflz60x-idris-base-1.3.0...
building '/nix/store/ac7z28g05kp9n901806xwvsx9kmak5w8-idris-1.3.0.drv'...
/nix/store/l46ky638p24vmh75k8jvdv6lzxi6md07-idris-1.3.0/nix-support:
propagated-build-inputs: /nix/store/6kyaw6cjsa91zlmn3pyhirmsxcflz60x-idris-base-1.3.0/nix-support/propagated-build-inputs
/nix/store/8pzm0gd2kgzdshddrqwgi1g6scjwi10w-idris-1.3.0
```
