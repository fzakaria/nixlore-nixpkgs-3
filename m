From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qiskit: init at 0.4.15
Date: Tue, 05 Jun 2018 19:41:50 +0000
Message-ID: <40395.c394835303@nixpkgs.nixlore.dev>
In-Reply-To: <40395@nixpkgs.nixlore.dev>
References: <40395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40395#issuecomment-394835303
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40395&attempt_id=7f526690-0832-4c8e-9586-69710cca2452)

Attempted: python2.pkgs.IBMQuantumExperience, python3.pkgs.IBMQuantumExperience, python3.pkgs.qiskit, python3.pkgs.qasm2image

The following builds were skipped because they don't evaluate on x86_64-darwin: python2.pkgs.qiskit, python2.pkgs.qasm2image

Partial log (click to expand)
```
Requirement already satisfied: pycparser in /nix/store/vygxpsgs6qjz8var12fn5n0phb1bzg0n-python3.6-pycparser-2.18/lib/python3.6/site-packages (from cffi>=1.7; platform_python_implementation != "PyPy"->cryptography>=1.3->requests-ntlm->IBMQuantumExperience>=1.8.29->qiskit==0.4.15) (2.18)
Installing collected packages: qiskit
Successfully installed qiskit-0.4.15
/private/tmp/nix-build-python3.6-qiskit-0.4.15.drv-0/qiskit-0.4.15
post-installation fixup
strip is /nix/store/yyak5sjv68n9vdgnkd2cb5djk1l9sqj5-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/bqrcjdp72dl1k13m9p0vz3vixp8cvd56-python3.6-qiskit-0.4.15/lib
patching script interpreter paths in /nix/store/bqrcjdp72dl1k13m9p0vz3vixp8cvd56-python3.6-qiskit-0.4.15
cannot build derivation '/nix/store/73lyg6ks9x5b48zgnc2w7s2nyds9551f-python3.6-qasm2image-0.5.0.drv': 2 dependencies couldn't be built
error: build of '/nix/store/73lyg6ks9x5b48zgnc2w7s2nyds9551f-python3.6-qasm2image-0.5.0.drv' failed
```
