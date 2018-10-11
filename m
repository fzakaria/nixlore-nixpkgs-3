From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qiskit: 0.5.7 -> 0.6.1
Date: Thu, 11 Oct 2018 09:58:21 +0000
Message-ID: <48152.c428895832@nixpkgs.nixlore.dev>
In-Reply-To: <48152@nixpkgs.nixlore.dev>
References: <48152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48152#issuecomment-428895832
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48152&attempt_id=d8b46d74-b7fb-423f-9115-0555362fc497)

Attempted: python36Packages.qiskit, python36Packages.qasm2image, python36Packages.IBMQuantumExperience, python27Packages.IBMQuantumExperience

Partial log (click to expand)
```
[ OK ] Testing with '/build/source/tests/examples/generic/ipea_3_pi_8.qasm'
[ OK ] Testing with '/build/source/tests/examples/generic/inverseqft2.qasm'
[ OK ] Testing with '/build/source/tests/examples/generic/inverseqft1.qasm'
[ OK ] Testing with '/build/source/tests/examples/generic/bigadder.qasm'
[ OK ] Testing with '/build/source/tests/examples/generic/adder.qasm'
[ OK ] Testing with '/build/source/tests/examples/generic/W-state.qasm'
/nix/store/2g0pb1nxjnizm8xnc9234mk8qb1k3k9a-python3.6-qiskit-0.6.1
/nix/store/gdglas9kd46cmgygsiw08x1anqzvrfv0-python3.6-qasm2image-0.8.0
/nix/store/n3m6bi0cfcjiinyc7yip8mdng8ncwrn8-python3.6-IBMQuantumExperience-2.0.3
/nix/store/4d2lifkv9c75dy67hm9zq20s8b3j39yr-python2.7-IBMQuantumExperience-2.0.3
```
