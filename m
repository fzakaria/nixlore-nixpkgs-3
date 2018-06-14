From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qiskit: init at 0.4.15
Date: Thu, 14 Jun 2018 07:17:31 +0000
Message-ID: <40395.c397196442@nixpkgs.nixlore.dev>
In-Reply-To: <40395@nixpkgs.nixlore.dev>
References: <40395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40395#issuecomment-397196442
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40395&attempt_id=fa2e6b13-008a-4e4f-b9ad-a7df3daddf80)

Attempted: python2.pkgs.IBMQuantumExperience, python3.pkgs.IBMQuantumExperience, python3.pkgs.qiskit, python3.pkgs.qasm2image

The following builds were skipped because they don't evaluate on x86_64-darwin: python2.pkgs.qiskit, python2.pkgs.qasm2image

Partial log (click to expand)
```
[ OK ] Testing with '/private/tmp/nix-build-python3.6-qasm2image-0.5.0.drv-0/source/tests/examples/ibmqx2/W3test.qasm'
[ OK ] Testing with '/private/tmp/nix-build-python3.6-qasm2image-0.5.0.drv-0/source/tests/examples/invalid/gate_no_found.qasm'
"Cannot find gate definition for 'w', line 5 file "
Error near line 4 Column 2ate/tmp/nix-build-python3.6-qasm2image-0.5.0.drv-0/source/tests/examples/invalid/missing_semicolon.qasm'
[ OK ] Testing with '/private/tmp/nix-build-python3.6-qasm2image-0.5.0.drv-0/source/tests/examples/invalid/missing_semicolon.qasm'
"Invalid version string. Expected '2.0;'.  Is the semicolon missing?"
/nix/store/51ymlhbypdlnf6bqlgxk71q5bwkazfrk-python2.7-IBMQuantumExperience-1.9.1
/nix/store/4n3gg875slg1xab4kiyz551r76j2giwn-python3.6-IBMQuantumExperience-1.9.1
/nix/store/m9jija39cgx59z9hnm8ijk1q65hhwfif-python3.6-qiskit-0.4.15
/nix/store/gm1iqdr3rqyhs7acssj3y16nxdsy2bdw-python3.6-qasm2image-0.5.0
```
