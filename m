From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qiskit: 0.5.4 -> 0.5.5
Date: Tue, 03 Jul 2018 10:10:16 +0000
Message-ID: <42901.c402091368@nixpkgs.nixlore.dev>
In-Reply-To: <42901@nixpkgs.nixlore.dev>
References: <42901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42901#issuecomment-402091368
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42901&attempt_id=5686dd2b-a008-4770-971a-13df81550842)

Attempted: python36Packages.qasm2image

Partial log (click to expand)
```
removing build/bdist.macosx-10.6-x86_64/wheel
glibPreInstallPhase
installing
/private/tmp/nix-build-python3.6-qasm2image-0.5.0.drv-0/source/dist /private/tmp/nix-build-python3.6-qasm2image-0.5.0.drv-0/source
Processing ./qasm2image-0.5.0-py3-none-any.whl
Collecting qiskit<0.5,>=0.4.11 (from qasm2image==0.5.0)
  Could not find a version that satisfies the requirement qiskit<0.5,>=0.4.11 (from qasm2image==0.5.0) (from versions: )
No matching distribution found for qiskit<0.5,>=0.4.11 (from qasm2image==0.5.0)
builder for '/nix/store/v5gbghgkqp5nqqgm9c8p2r6lsp8khy0d-python3.6-qasm2image-0.5.0.drv' failed with exit code 1
[31;1merror:[0m build of '/nix/store/v5gbghgkqp5nqqgm9c8p2r6lsp8khy0d-python3.6-qasm2image-0.5.0.drv' failed
```
