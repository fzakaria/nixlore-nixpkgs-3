From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qiskit: init at 0.4.15
Date: Thu, 14 Jun 2018 07:21:22 +0000
Message-ID: <40395.c397197308@nixpkgs.nixlore.dev>
In-Reply-To: <40395@nixpkgs.nixlore.dev>
References: <40395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40395#issuecomment-397197308
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40395&attempt_id=ce03f4c9-4f8b-434c-9516-d3fce6688d90)

Attempted: python2.pkgs.IBMQuantumExperience, python3.pkgs.IBMQuantumExperience, python3.pkgs.qiskit, python3.pkgs.qasm2image

The following builds were skipped because they don't evaluate on aarch64-linux: python2.pkgs.qiskit, python2.pkgs.qasm2image

Partial log (click to expand)
```
[ OK ] Testing with '/build/source/tests/examples/generic/ipea_3_pi_8.qasm'
[ OK ] Testing with '/build/source/tests/examples/generic/inverseqft2.qasm'
[ OK ] Testing with '/build/source/tests/examples/generic/inverseqft1.qasm'
[ OK ] Testing with '/build/source/tests/examples/generic/bigadder.qasm'
[ OK ] Testing with '/build/source/tests/examples/generic/adder.qasm'
[ OK ] Testing with '/build/source/tests/examples/generic/W-state.qasm'
/nix/store/wcfsyalak4kx75wqykww09p7jzkf801p-python2.7-IBMQuantumExperience-1.9.1
/nix/store/052s7cmwvf5qh9w7rpspaycrgs2japb2-python3.6-IBMQuantumExperience-1.9.1
/nix/store/hqgfa10hl3mwdcfs28k1884akcaq2rq5-python3.6-qiskit-0.4.15
/nix/store/8jak1y8sx45k4n8xahldn4bby1dl01vl-python3.6-qasm2image-0.5.0
```
