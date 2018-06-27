From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pynac: 0.7.21 -> 0.7.22
Date: Wed, 27 Jun 2018 12:42:42 +0000
Message-ID: <42650.c400657978@nixpkgs.nixlore.dev>
In-Reply-To: <42650@nixpkgs.nixlore.dev>
References: <42650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42650#issuecomment-400657978
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42650&attempt_id=2eb81afa-0005-483e-b8ff-e594ea9481f1)

Attempted: pynac

Partial log (click to expand)
```
make[2]: Leaving directory '/build/source'
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/4n8pfywfmhl5m5pmwk33xi4fji6gx17f-pynac-0.7.22
shrinking /nix/store/4n8pfywfmhl5m5pmwk33xi4fji6gx17f-pynac-0.7.22/lib/libpynac.so.18.3.0
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4n8pfywfmhl5m5pmwk33xi4fji6gx17f-pynac-0.7.22/lib
patching script interpreter paths in /nix/store/4n8pfywfmhl5m5pmwk33xi4fji6gx17f-pynac-0.7.22
checking for references to /build in /nix/store/4n8pfywfmhl5m5pmwk33xi4fji6gx17f-pynac-0.7.22...
/nix/store/4n8pfywfmhl5m5pmwk33xi4fji6gx17f-pynac-0.7.22
```
