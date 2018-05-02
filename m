From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ltrace: fix warnings and bugs using patches from debian
Date: Wed, 02 May 2018 18:48:12 +0000
Message-ID: <39877.c386081613@nixpkgs.nixlore.dev>
In-Reply-To: <39877@nixpkgs.nixlore.dev>
References: <39877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39877#issuecomment-386081613
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39877&attempt_id=3141fd5e-d307-4884-bf0d-aca5e4fa9fe1)

Attempted: ltrace

Partial log (click to expand)
```
make[2]: Leaving directory '/build/ltrace-0.7.3/testsuite'
make[1]: Leaving directory '/build/ltrace-0.7.3/testsuite'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/g3c041iwm2qr4rsirf6kgglg0f0kmwbr-ltrace-0.7.3
shrinking /nix/store/g3c041iwm2qr4rsirf6kgglg0f0kmwbr-ltrace-0.7.3/bin/ltrace
gzipping man pages under /nix/store/g3c041iwm2qr4rsirf6kgglg0f0kmwbr-ltrace-0.7.3/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/g3c041iwm2qr4rsirf6kgglg0f0kmwbr-ltrace-0.7.3/bin
patching script interpreter paths in /nix/store/g3c041iwm2qr4rsirf6kgglg0f0kmwbr-ltrace-0.7.3
checking for references to /build in /nix/store/g3c041iwm2qr4rsirf6kgglg0f0kmwbr-ltrace-0.7.3...
```
