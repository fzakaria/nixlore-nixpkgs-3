From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] pythonPackages.rlp: 1.0.1 -> 1.0.2 (with some new deps)
Date: Tue, 11 Sep 2018 12:28:43 +0000
Message-ID: <45644.c420256331@nixpkgs.nixlore.dev>
In-Reply-To: <45644@nixpkgs.nixlore.dev>
References: <45644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45644#issuecomment-420256331
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45644&attempt_id=f4485788-d5b0-423f-a23b-c5e08bac9689)

Attempted: python3.pkgs.eth-hash, python3.pkgs.eth-typing, python3.pkgs.eth-utils

The following builds were skipped because they don't evaluate on x86_64-linux: pythob2.pkgs.eth-hash, python2.pkgs.eth-typing, python2.pkgs.eth-utils

Partial log (click to expand)
```
eth-typing==1.1.0
eth-utils==1.2.0
pycrypto==3.6.6
pycryptodome==3.6.6
pysha3==1.0.2
toolz==0.9.0

/nix/store/qav2n7z0bw34ggl2iar8525ipjdq6vcx-python3.6-eth-hash-0.1.4
/nix/store/pxvzfjvk8y6y3h9mdlci0akw6livds63-python3.6-eth-typing-1.1.0
/nix/store/0s3ixsbj1zzvvbqppghr6gqz059350pc-python3.6-eth-utils-1.2.0
```
