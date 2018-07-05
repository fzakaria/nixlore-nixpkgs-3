From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackaes.grpcio-tools: init at 1.13.0
Date: Thu, 05 Jul 2018 07:52:34 +0000
Message-ID: <43022.c402636479@nixpkgs.nixlore.dev>
In-Reply-To: <43022@nixpkgs.nixlore.dev>
References: <43022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43022#issuecomment-402636479
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43022&attempt_id=7d810607-5e71-44d9-b402-10de2215eba0)

Attempted: python2.pkgs.grpcio-tools, python3.pkgs.grpcio-tools

Partial log (click to expand)
```
/build/grpcio-tools-1.13.0
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/r3bmpl079k8hqqhkj6sscvdnixq6693l-python2.7-grpcio-tools-1.13.0
shrinking /nix/store/r3bmpl079k8hqqhkj6sscvdnixq6693l-python2.7-grpcio-tools-1.13.0/lib/python2.7/site-packages/grpc_tools/_protoc_compiler.so
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/r3bmpl079k8hqqhkj6sscvdnixq6693l-python2.7-grpcio-tools-1.13.0/lib
patching script interpreter paths in /nix/store/r3bmpl079k8hqqhkj6sscvdnixq6693l-python2.7-grpcio-tools-1.13.0
checking for references to /build in /nix/store/r3bmpl079k8hqqhkj6sscvdnixq6693l-python2.7-grpcio-tools-1.13.0...
/nix/store/r3bmpl079k8hqqhkj6sscvdnixq6693l-python2.7-grpcio-tools-1.13.0
/nix/store/53p3pz1sllxwdzld7f9pmap04b9y49n9-python3.6-grpcio-tools-1.13.0
```
