From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qiskit: 0.5.7 -> 0.6.1
Date: Thu, 11 Oct 2018 09:57:32 +0000
Message-ID: <48152.c428895596@nixpkgs.nixlore.dev>
In-Reply-To: <48152@nixpkgs.nixlore.dev>
References: <48152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48152#issuecomment-428895596
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48152&attempt_id=08a089ac-ef83-46ae-be3b-5873ae552613)

Attempted: python36Packages.qiskit, python36Packages.qasm2image, python36Packages.IBMQuantumExperience, python27Packages.IBMQuantumExperience

Partial log (click to expand)
```
[ OK ] Testing with '/private/tmp/nix-build-python3.6-qasm2image-0.8.0.drv-0/source/tests/examples/ibmqx2/W3test.qasm'
[ OK ] Testing with '/private/tmp/nix-build-python3.6-qasm2image-0.8.0.drv-0/source/tests/examples/invalid/gate_no_found.qasm'
"Cannot find gate definition for 'w', line 5 file "
Error near line 4 Column 2ate/tmp/nix-build-python3.6-qasm2image-0.8.0.drv-0/source/tests/examples/invalid/missing_semicolon.qasm'
[ OK ] Testing with '/private/tmp/nix-build-python3.6-qasm2image-0.8.0.drv-0/source/tests/examples/invalid/missing_semicolon.qasm'
"Invalid version string. Expected '2.0;'.  Is the semicolon missing?"
/nix/store/vb43cky6lgjbkqnx1ly973hj32brlaap-python3.6-qiskit-0.6.1
/nix/store/lllnsw5igbv9qr0g7abhxxpr00vpxjv1-python3.6-qasm2image-0.8.0
/nix/store/vw4lh9wa9yrx62dimw9m5klbgn03vnnw-python3.6-IBMQuantumExperience-2.0.3
/nix/store/87gx4hnqb4bh8bcmpigr5grb6319hl6c-python2.7-IBMQuantumExperience-2.0.3
```
