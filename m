From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qiskit: init at 0.4.15
Date: Tue, 05 Jun 2018 15:30:08 +0000
Message-ID: <40395.c394754060@nixpkgs.nixlore.dev>
In-Reply-To: <40395@nixpkgs.nixlore.dev>
References: <40395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40395#issuecomment-394754060
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40395&attempt_id=95455b37-bd1d-4d38-b580-ce4a5d46053c)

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
/nix/store/fy5pm0v4hd3bjfnlhawixw7q88x7g4rb-python3.6-qiskit-0.4.15
/nix/store/y70ivwn62bzg783nz7vnzpw0803sqxs8-python3.6-qasm2image-0.5.0
```
