From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] idris: Recurse into attrs, fix build and remove unneeded overrides
Date: Fri, 13 Jul 2018 21:54:37 +0000
Message-ID: <43444.c404963733@nixpkgs.nixlore.dev>
In-Reply-To: <43444@nixpkgs.nixlore.dev>
References: <43444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43444#issuecomment-404963733
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43444&attempt_id=793364f6-c46e-42a0-b54f-47e43e2a4ebb)

Attempted: idris

Partial log (click to expand)
```
post-installation fixup
moving /nix/store/7maq8cmih3v4y3n1cxi7w01azixl35mz-idris-base-1.3.0/doc to /nix/store/7maq8cmih3v4y3n1cxi7w01azixl35mz-idris-base-1.3.0/share/doc
shrinking RPATHs of ELF executables and libraries in /nix/store/7maq8cmih3v4y3n1cxi7w01azixl35mz-idris-base-1.3.0
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/7maq8cmih3v4y3n1cxi7w01azixl35mz-idris-base-1.3.0
checking for references to /build in /nix/store/7maq8cmih3v4y3n1cxi7w01azixl35mz-idris-base-1.3.0...
building '/nix/store/snxbhx1g6c3s487snvgdnkilzsn5m107-idris-1.3.0.drv'...
/nix/store/gdskxkj82lir32qdwlrxfkb7czx1x5ba-idris-1.3.0/nix-support:
propagated-build-inputs: /nix/store/7maq8cmih3v4y3n1cxi7w01azixl35mz-idris-base-1.3.0/nix-support/propagated-build-inputs
/nix/store/kl2hz7vl0zsb4g9bnap09ba1jddy117p-idris-1.3.0
```
