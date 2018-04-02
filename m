From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jpegoptim: 1.4.4 -> 1.4.5
Date: Mon, 02 Apr 2018 18:43:43 +0000
Message-ID: <38349.c378007044@nixpkgs.nixlore.dev>
In-Reply-To: <38349@nixpkgs.nixlore.dev>
References: <38349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38349#issuecomment-378007044
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38349&attempt_id=42f132f3-70d8-4e80-9c61-47a69938fe43)

Attempted: jpegoptim

Partial log (click to expand)
```
/nix/store/c8bwnx988ckbw2igggv41s1mbd0v743m-coreutils-8.29/bin/install -c -m 755 jpegoptim /nix/store/jaxbw62injc26qkfgnwqxmswx060nj5n-jpegoptim-1.4.5/bin/jpegoptim
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/jaxbw62injc26qkfgnwqxmswx060nj5n-jpegoptim-1.4.5
shrinking /nix/store/jaxbw62injc26qkfgnwqxmswx060nj5n-jpegoptim-1.4.5/bin/jpegoptim
gzipping man pages under /nix/store/jaxbw62injc26qkfgnwqxmswx060nj5n-jpegoptim-1.4.5/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/jaxbw62injc26qkfgnwqxmswx060nj5n-jpegoptim-1.4.5/bin
patching script interpreter paths in /nix/store/jaxbw62injc26qkfgnwqxmswx060nj5n-jpegoptim-1.4.5
checking for references to /build in /nix/store/jaxbw62injc26qkfgnwqxmswx060nj5n-jpegoptim-1.4.5...
/nix/store/jaxbw62injc26qkfgnwqxmswx060nj5n-jpegoptim-1.4.5
```
