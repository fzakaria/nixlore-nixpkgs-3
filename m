From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qiskit: 0.5.4 -> 0.5.5
Date: Tue, 03 Jul 2018 10:09:28 +0000
Message-ID: <42901.c402091066@nixpkgs.nixlore.dev>
In-Reply-To: <42901@nixpkgs.nixlore.dev>
References: <42901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42901#issuecomment-402091066
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42901&attempt_id=b0d20835-aa5b-4660-afc0-c0e4bb05ba0a)

Attempted: python36Packages.qiskit

Partial log (click to expand)
```
Requirement already satisfied: asn1crypto>=0.21.0 in /nix/store/fh8dg5xmpgbq60n2cs5xxxjh5sx0xb3a-python3.6-asn1crypto-0.24.0/lib/python3.6/site-packages (from cryptography>=1.3->requests-ntlm->IBMQuantumExperience>=1.9.6->qiskit==0.5.5) (0.24.0)
Requirement already satisfied: pycparser in /nix/store/dvjr1rbr1nsdmglvfvzgjlfabh1smciw-python3.6-pycparser-2.18/lib/python3.6/site-packages (from cffi>=1.7; platform_python_implementation != "PyPy"->cryptography>=1.3->requests-ntlm->IBMQuantumExperience>=1.9.6->qiskit==0.5.5) (2.18)
Installing collected packages: qiskit
Successfully installed qiskit-0.5.5
/private/tmp/nix-build-python3.6-qiskit-0.5.5.drv-0/qiskit-0.5.5
post-installation fixup
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/kj4cw9jg2rxmwiv91a2vfmf9wq42vnfm-python3.6-qiskit-0.5.5/lib
patching script interpreter paths in /nix/store/kj4cw9jg2rxmwiv91a2vfmf9wq42vnfm-python3.6-qiskit-0.5.5
/nix/store/kj4cw9jg2rxmwiv91a2vfmf9wq42vnfm-python3.6-qiskit-0.5.5
```
