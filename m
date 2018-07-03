From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qiskit: 0.5.4 -> 0.5.5
Date: Tue, 03 Jul 2018 10:08:58 +0000
Message-ID: <42901.c402090896@nixpkgs.nixlore.dev>
In-Reply-To: <42901@nixpkgs.nixlore.dev>
References: <42901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42901#issuecomment-402090896
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42901&attempt_id=296b3397-400b-4dc6-ada1-fa7aa0d5869c)

Attempted: python36Packages.qiskit

Partial log (click to expand)
```
Requirement already satisfied: pycparser in /nix/store/wandhpq6zbksfr7q585axmhrdrvvmh3g-python3.6-pycparser-2.18/lib/python3.6/site-packages (from cffi>=1.7; platform_python_implementation != "PyPy"->cryptography>=1.3->requests-ntlm->IBMQuantumExperience>=1.9.6->qiskit==0.5.5) (2.18)
Installing collected packages: qiskit
Successfully installed qiskit-0.5.5
/build/qiskit-0.5.5
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/wq5iry8iqa62r96g6p6ivvxbr2ampxf6-python3.6-qiskit-0.5.5
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wq5iry8iqa62r96g6p6ivvxbr2ampxf6-python3.6-qiskit-0.5.5/lib
patching script interpreter paths in /nix/store/wq5iry8iqa62r96g6p6ivvxbr2ampxf6-python3.6-qiskit-0.5.5
checking for references to /build in /nix/store/wq5iry8iqa62r96g6p6ivvxbr2ampxf6-python3.6-qiskit-0.5.5...
```
