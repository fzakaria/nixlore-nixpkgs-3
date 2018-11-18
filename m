From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.xarray: 0.10.9 -> 0.11.0
Date: Sun, 18 Nov 2018 12:22:48 +0000
Message-ID: <50581.c439688857@nixpkgs.nixlore.dev>
In-Reply-To: <50581@nixpkgs.nixlore.dev>
References: <50581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50581#issuecomment-439688857
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50581&attempt_id=7846ca6e-9eb8-40c4-ae8d-08675768d52d)

Attempted: python27Packages.xarray, python36Packages.xarray

Partial log (click to expand)
```
Requirement already satisfied: six>=1.5 in /nix/store/gh75sa1lkavznxqv9qbsbvqbkx4j79zs-python3.6-six-1.11.0/lib/python3.6/site-packages (from python-dateutil>=2.5.0->pandas>=0.19.2->xarray==0.11.0) (1.11.0)
Installing collected packages: xarray
Successfully installed xarray-0.11.0
/build/xarray-0.11.0
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/91m4269yslq7ildi5jzkljrlr5nfa7rj-python3.6-xarray-0.11.0
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/91m4269yslq7ildi5jzkljrlr5nfa7rj-python3.6-xarray-0.11.0/lib
patching script interpreter paths in /nix/store/91m4269yslq7ildi5jzkljrlr5nfa7rj-python3.6-xarray-0.11.0
checking for references to /build in /nix/store/91m4269yslq7ildi5jzkljrlr5nfa7rj-python3.6-xarray-0.11.0...
```
