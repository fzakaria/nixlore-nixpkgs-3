From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qiskit: init at 0.4.15
Date: Mon, 28 May 2018 11:59:22 +0000
Message-ID: <40395.c392508008@nixpkgs.nixlore.dev>
In-Reply-To: <40395@nixpkgs.nixlore.dev>
References: <40395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40395#issuecomment-392508008
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40395&attempt_id=874f6cf4-8712-4e3f-bd10-f4ba766139b2)

Attempted: python2.pkgs.IBMQuantumExperience, python2.pkgs.qiskit, python3.pkgs.IBMQuantumExperience, python3.pkgs.qiskit, python3.pkgs.qasm2image

The following builds were skipped because they don't evaluate on aarch64-linux: python2.pkgs.qasm2image

Partial log (click to expand)
```
Successfully installed qiskit-0.4.15
/build/qiskit-0.4.15
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/aq2wricp2kissdq9zrj7ipvvmivwbczi-python3.6-qiskit-0.4.15
strip is /nix/store/8yfik687kfccisxnad42j19lfb7ij9b4-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/aq2wricp2kissdq9zrj7ipvvmivwbczi-python3.6-qiskit-0.4.15/lib
patching script interpreter paths in /nix/store/aq2wricp2kissdq9zrj7ipvvmivwbczi-python3.6-qiskit-0.4.15
checking for references to /build in /nix/store/aq2wricp2kissdq9zrj7ipvvmivwbczi-python3.6-qiskit-0.4.15...
cannot build derivation '/nix/store/xx3879w4ys1i81kllxmamfvqqqzpxzww-python3.6-qasm2image-0.5.0.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/2dysyn5v2ms0m3lja4f297p5vr88ygl7-python2.7-qiskit-0.4.15.drv', '/nix/store/xx3879w4ys1i81kllxmamfvqqqzpxzww-python3.6-qasm2image-0.5.0.drv' failed
```
