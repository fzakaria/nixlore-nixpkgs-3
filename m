From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackaes.grpcio-tools: init at 1.13.0
Date: Thu, 05 Jul 2018 06:22:12 +0000
Message-ID: <43022.c402617960@nixpkgs.nixlore.dev>
In-Reply-To: <43022@nixpkgs.nixlore.dev>
References: <43022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43022#issuecomment-402617960
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43022&attempt_id=202f5486-2175-4d04-9697-9ae20cbb4047)

Attempted: python2.pkgs.grpcio-tools, python3.pkgs.grpcio-tools

Partial log (click to expand)
```
/build/grpcio-tools-1.13.0
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/mzgqaaz6hw0cisyappxjhjl8bj5hw16q-python3.6-grpcio-tools-1.13.0
shrinking /nix/store/mzgqaaz6hw0cisyappxjhjl8bj5hw16q-python3.6-grpcio-tools-1.13.0/lib/python3.6/site-packages/grpc_tools/_protoc_compiler.cpython-36m-x86_64-linux-gnu.so
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/mzgqaaz6hw0cisyappxjhjl8bj5hw16q-python3.6-grpcio-tools-1.13.0/lib
patching script interpreter paths in /nix/store/mzgqaaz6hw0cisyappxjhjl8bj5hw16q-python3.6-grpcio-tools-1.13.0
checking for references to /build in /nix/store/mzgqaaz6hw0cisyappxjhjl8bj5hw16q-python3.6-grpcio-tools-1.13.0...
/nix/store/f5nbfl1qc3p15pyccsfnq886zsb8y47b-python2.7-grpcio-tools-1.13.0
/nix/store/mzgqaaz6hw0cisyappxjhjl8bj5hw16q-python3.6-grpcio-tools-1.13.0
```
