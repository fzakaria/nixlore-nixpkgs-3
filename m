From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qiskit: init at 0.4.15
Date: Mon, 28 May 2018 12:08:47 +0000
Message-ID: <40395.c392510021@nixpkgs.nixlore.dev>
In-Reply-To: <40395@nixpkgs.nixlore.dev>
References: <40395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40395#issuecomment-392510021
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40395&attempt_id=10b4c1b1-bfb4-4768-bc47-7960c5d31b29)

Attempted: python2.pkgs.IBMQuantumExperience, python2.pkgs.qiskit, python3.pkgs.IBMQuantumExperience, python3.pkgs.qiskit, python3.pkgs.qasm2image

The following builds were skipped because they don't evaluate on x86_64-linux: python2.pkgs.qasm2image

Partial log (click to expand)
```
Successfully installed qiskit-0.4.15
/build/qiskit-0.4.15
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/9m9k2xvz7rqlh3mryapr8kp6bg8lwq3p-python3.6-qiskit-0.4.15
strip is /nix/store/92d2ifxcni4n3zx9s8wnkcjlvnx5ajlc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9m9k2xvz7rqlh3mryapr8kp6bg8lwq3p-python3.6-qiskit-0.4.15/lib
patching script interpreter paths in /nix/store/9m9k2xvz7rqlh3mryapr8kp6bg8lwq3p-python3.6-qiskit-0.4.15
checking for references to /build in /nix/store/9m9k2xvz7rqlh3mryapr8kp6bg8lwq3p-python3.6-qiskit-0.4.15...
cannot build derivation '/nix/store/xvmqnbrsiqx1243hfb5979ckly7c2xrk-python3.6-qasm2image-0.5.0.drv': 2 dependencies couldn't be built
error: build of '/nix/store/4drls6bmdzmkfhiiwnm2fp71shdxlkqf-python2.7-qiskit-0.4.15.drv', '/nix/store/xvmqnbrsiqx1243hfb5979ckly7c2xrk-python3.6-qasm2image-0.5.0.drv' failed
```
