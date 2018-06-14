From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qiskit: init at 0.4.15
Date: Thu, 14 Jun 2018 07:17:24 +0000
Message-ID: <40395.c397196412@nixpkgs.nixlore.dev>
In-Reply-To: <40395@nixpkgs.nixlore.dev>
References: <40395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40395#issuecomment-397196412
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40395&attempt_id=5d436e2b-7f66-4010-949f-6c8c8c558b3e)

Attempted: python2.pkgs.IBMQuantumExperience, python3.pkgs.IBMQuantumExperience, python3.pkgs.qiskit, python3.pkgs.qasm2image

The following builds were skipped because they don't evaluate on x86_64-linux: python2.pkgs.qiskit, python2.pkgs.qasm2image

Partial log (click to expand)
```
[ OK ] Testing with '/build/source/tests/examples/ibmqx2/iswap.qasm'
[ OK ] Testing with '/build/source/tests/examples/ibmqx2/qe_qft_4.qasm'
[ OK ] Testing with '/build/source/tests/examples/ibmqx2/qe_qft_5.qasm'
[ OK ] Testing with '/build/source/tests/examples/ibmqx2/W3test.qasm'
[ OK ] Testing with '/build/source/tests/examples/ibmqx2/qe_qft_3.qasm'
[ OK ] Testing with '/build/source/tests/examples/ibmqx2/011_3_qubit_grover_50_.qasm'
/nix/store/pnpp8hkc772lvbksid7243m18fkxahna-python2.7-IBMQuantumExperience-1.9.1
/nix/store/qz3s657waplhrv2cqkjbslqg4s0vy8aa-python3.6-IBMQuantumExperience-1.9.1
/nix/store/3vd475pq9fslg5n8qj8pb9zfs2wp8v4i-python3.6-qiskit-0.4.15
/nix/store/5kbbdmcfnsyh4k4nnjsyh3arzm71dvyb-python3.6-qasm2image-0.5.0
```
