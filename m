From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qiskit: 0.5.7 -> 0.6.1
Date: Thu, 11 Oct 2018 09:58:10 +0000
Message-ID: <48152.c428895779@nixpkgs.nixlore.dev>
In-Reply-To: <48152@nixpkgs.nixlore.dev>
References: <48152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48152#issuecomment-428895779
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48152&attempt_id=bd91c851-7a2b-4cc2-a2bb-781039fd7ff6)

Attempted: python36Packages.qiskit, python36Packages.qasm2image, python36Packages.IBMQuantumExperience, python27Packages.IBMQuantumExperience

Partial log (click to expand)
```
[ OK ] Testing with '/build/source/tests/examples/ibmqx2/iswap.qasm'
[ OK ] Testing with '/build/source/tests/examples/ibmqx2/qe_qft_4.qasm'
[ OK ] Testing with '/build/source/tests/examples/ibmqx2/qe_qft_5.qasm'
[ OK ] Testing with '/build/source/tests/examples/ibmqx2/W3test.qasm'
[ OK ] Testing with '/build/source/tests/examples/ibmqx2/qe_qft_3.qasm'
[ OK ] Testing with '/build/source/tests/examples/ibmqx2/011_3_qubit_grover_50_.qasm'
/nix/store/gq27bamlirg6ab3ar1bslc34kdvjv9y5-python3.6-qiskit-0.6.1
/nix/store/wih8jb2in174b3z10843pq3pp98wcbc7-python3.6-qasm2image-0.8.0
/nix/store/ijwqlx2h1zbyigx2y1m25j5asy1jjk8i-python3.6-IBMQuantumExperience-2.0.3
/nix/store/d7zla6pgww4dzdhkc0yxrdcswyc44a96-python2.7-IBMQuantumExperience-2.0.3
```
