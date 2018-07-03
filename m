From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qiskit: 0.5.4 -> 0.5.5
Date: Tue, 03 Jul 2018 10:10:49 +0000
Message-ID: <42901.c402091541@nixpkgs.nixlore.dev>
In-Reply-To: <42901@nixpkgs.nixlore.dev>
References: <42901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42901#issuecomment-402091541
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42901&attempt_id=ae7f58e4-73ab-47f0-9dd1-976b8aa0f8a9)

Attempted: python36Packages.qasm2image

Partial log (click to expand)
```
/build/source/dist /build/source
Processing ./qasm2image-0.5.0-py3-none-any.whl
Requirement already satisfied: cairocffi in /nix/store/q6vm60m25kf5mmyk3afzg1ycd0y7w0rf-python3.6-cairocffi-0.8.1/lib/python3.6/site-packages (from qasm2image==0.5.0) (0.8.1)
Requirement already satisfied: cairosvg in /nix/store/mfcrjdwiwsblvlkdszrw9s7phnvj2d7p-python3.6-CairoSVG-2.1.3/lib/python3.6/site-packages (from qasm2image==0.5.0) (2.1.3)
Requirement already satisfied: svgwrite in /nix/store/vhqgkv3jfsrgwcdi5n9j747wqvzqb64x-python3.6-svgwrite-1.1.6/lib/python3.6/site-packages (from qasm2image==0.5.0) (1.1.6)
Collecting qiskit<0.5,>=0.4.11 (from qasm2image==0.5.0)
  Could not find a version that satisfies the requirement qiskit<0.5,>=0.4.11 (from qasm2image==0.5.0) (from versions: )
No matching distribution found for qiskit<0.5,>=0.4.11 (from qasm2image==0.5.0)
builder for '/nix/store/58h19s38vqsv9sj3mqw2b208jkp8bs4c-python3.6-qasm2image-0.5.0.drv' failed with exit code 1
error: build of '/nix/store/58h19s38vqsv9sj3mqw2b208jkp8bs4c-python3.6-qasm2image-0.5.0.drv' failed
```
