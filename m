From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qiskit: init at 0.4.15
Date: Tue, 05 Jun 2018 15:25:13 +0000
Message-ID: <40395.c394752221@nixpkgs.nixlore.dev>
In-Reply-To: <40395@nixpkgs.nixlore.dev>
References: <40395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40395#issuecomment-394752221
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40395&attempt_id=46fd9876-0eca-4897-ba38-487c0a6b08a2)

Attempted: python2.pkgs.IBMQuantumExperience, python3.pkgs.IBMQuantumExperience, python3.pkgs.qiskit, python3.pkgs.qasm2image

The following builds were skipped because they don't evaluate on x86_64-linux: python2.pkgs.qiskit, python2.pkgs.qasm2image

Partial log (click to expand)
```
[ OK ] Testing with '/build/source/tests/examples/ibmqx2/Deutsch_Algorithm.qasm'
[ OK ] Testing with '/build/source/tests/examples/invalid/gate_no_found.qasm'
"Cannot find gate definition for 'w', line 5 file "
Error near line 4 Column 2d/source/tests/examples/invalid/missing_semicolon.qasm'
[ OK ] Testing with '/build/source/tests/examples/invalid/missing_semicolon.qasm'
"Invalid version string. Expected '2.0;'.  Is the semicolon missing?"
/nix/store/pnpp8hkc772lvbksid7243m18fkxahna-python2.7-IBMQuantumExperience-1.9.1
/nix/store/qz3s657waplhrv2cqkjbslqg4s0vy8aa-python3.6-IBMQuantumExperience-1.9.1
/nix/store/7inr9rmnp596b2lfpj339956zqlh7i74-python3.6-qiskit-0.4.15
/nix/store/r11c094x8p1f4d13i02p1nhd7zxprw5z-python3.6-qasm2image-0.5.0
```
