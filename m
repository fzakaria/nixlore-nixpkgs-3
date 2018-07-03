From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qiskit: 0.5.4 -> 0.5.5
Date: Tue, 03 Jul 2018 10:10:36 +0000
Message-ID: <42901.c402091488@nixpkgs.nixlore.dev>
In-Reply-To: <42901@nixpkgs.nixlore.dev>
References: <42901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42901#issuecomment-402091488
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42901&attempt_id=5fad0bfa-3016-4a9e-aea7-dcc0c490f3c1)

Attempted: python36Packages.qasm2image

Partial log (click to expand)
```
/build/source/dist /build/source
Processing ./qasm2image-0.5.0-py3-none-any.whl
Requirement already satisfied: cairocffi in /nix/store/zwhkj31c6hcxg1gnx013xxk0fw6nbwx8-python3.6-cairocffi-0.8.1/lib/python3.6/site-packages (from qasm2image==0.5.0) (0.8.1)
Requirement already satisfied: cairosvg in /nix/store/ar7a2ns27ck78y8n2q9cr90nzv6q182l-python3.6-CairoSVG-2.1.3/lib/python3.6/site-packages (from qasm2image==0.5.0) (2.1.3)
Requirement already satisfied: svgwrite in /nix/store/g5lww9yy8xpvvxg95k3735w2chz4ziwg-python3.6-svgwrite-1.1.6/lib/python3.6/site-packages (from qasm2image==0.5.0) (1.1.6)
Collecting qiskit<0.5,>=0.4.11 (from qasm2image==0.5.0)
  Could not find a version that satisfies the requirement qiskit<0.5,>=0.4.11 (from qasm2image==0.5.0) (from versions: )
No matching distribution found for qiskit<0.5,>=0.4.11 (from qasm2image==0.5.0)
builder for '/nix/store/s0qz20jlibiy1wh2pxj1sfx54cblfraa-python3.6-qasm2image-0.5.0.drv' failed with exit code 1
error: build of '/nix/store/s0qz20jlibiy1wh2pxj1sfx54cblfraa-python3.6-qasm2image-0.5.0.drv' failed
```
