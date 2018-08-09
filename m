From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] {cc,bintools}-wrapper, ghc, libgcc: Define wrapper env vars as full paths
Date: Thu, 09 Aug 2018 00:40:07 +0000
Message-ID: <44767.c411599651@nixpkgs.nixlore.dev>
In-Reply-To: <44767@nixpkgs.nixlore.dev>
References: <44767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44767#issuecomment-411599651
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44767&attempt_id=2932e62b-612f-4ce3-9cec-e2a6b38a3e01)

Attempted: libgcc

Partial log (click to expand)
```
wrong ELF type
wrong ELF type
wrong ELF type
wrong ELF type
shrinking RPATHs of ELF executables and libraries in /nix/store/0axjlvjim0i5zjj6yx891sy0p1xcaaz0-libgcc-7.3.0-dev
/nix/store/jggkjfzggjwrb3h9j24kx9i54vnpf3qs-binutils-2.30/bin/strip is /nix/store/jggkjfzggjwrb3h9j24kx9i54vnpf3qs-binutils-2.30/bin/strip
stripping (with command /nix/store/jggkjfzggjwrb3h9j24kx9i54vnpf3qs-binutils-2.30/bin/strip and flags -S) in /nix/store/0axjlvjim0i5zjj6yx891sy0p1xcaaz0-libgcc-7.3.0-dev/lib
patching script interpreter paths in /nix/store/0axjlvjim0i5zjj6yx891sy0p1xcaaz0-libgcc-7.3.0-dev
checking for references to /build in /nix/store/0axjlvjim0i5zjj6yx891sy0p1xcaaz0-libgcc-7.3.0-dev...
/nix/store/0mkvv304n0pz31aaakn5kcz36w6qkdc7-libgcc-7.3.0
```
