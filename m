From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.ase: 3.16.2 -> 3.17.0
Date: Mon, 26 Nov 2018 04:35:26 +0000
Message-ID: <50645.c441516640@nixpkgs.nixlore.dev>
In-Reply-To: <50645@nixpkgs.nixlore.dev>
References: <50645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50645#issuecomment-441516640
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50645&attempt_id=e73164fa-b325-4bb2-a067-6c369b1a2df3)

Attempted: python3Packages.boltztrap2, python3Packages.dftfit, python3Packages.lammps-cython

The following builds were skipped because they don't evaluate on x86_64-linux: pythonPackages.boltztrap2, pythonPackages.dftfit, pythonPackages.lammps-cython

Partial log (click to expand)
```
strip is /nix/store/n4hb93w6j076xcjw5pm09rdmc09s075b-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/m4cc4sfv4ndn68a37xz3brwhf4876kiq-python3.7-ipyparallel-6.2.3/lib  /nix/store/m4cc4sfv4ndn68a37xz3brwhf4876kiq-python3.7-ipyparallel-6.2.3/bin
patching script interpreter paths in /nix/store/m4cc4sfv4ndn68a37xz3brwhf4876kiq-python3.7-ipyparallel-6.2.3
checking for references to /build in /nix/store/m4cc4sfv4ndn68a37xz3brwhf4876kiq-python3.7-ipyparallel-6.2.3...
wrapping `/nix/store/m4cc4sfv4ndn68a37xz3brwhf4876kiq-python3.7-ipyparallel-6.2.3/bin/ipengine'...
wrapping `/nix/store/m4cc4sfv4ndn68a37xz3brwhf4876kiq-python3.7-ipyparallel-6.2.3/bin/ipcontroller'...
wrapping `/nix/store/m4cc4sfv4ndn68a37xz3brwhf4876kiq-python3.7-ipyparallel-6.2.3/bin/ipcluster'...
cannot build derivation '/nix/store/xwc6sqh6c75s8fd20zxpjhahyarsbqz5-python3.7-pygmo-2.8.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/4qvhl6pxj31pfyc1fmn5z3zkpbwjfs0g-python3.7-dftfit-0.4.22.drv': 5 dependencies couldn't be built
error: build of '/nix/store/42gklci4g629f4g6inz0six3mab14f96-python3.7-lammps-cython-0.5.7.drv', '/nix/store/4qvhl6pxj31pfyc1fmn5z3zkpbwjfs0g-python3.7-dftfit-0.4.22.drv' failed
```
