From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pyslurm: 20180604 -> 20180811
Date: Fri, 07 Sep 2018 06:22:31 +0000
Message-ID: <46187.c419335636@nixpkgs.nixlore.dev>
In-Reply-To: <46187@nixpkgs.nixlore.dev>
References: <46187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46187#issuecomment-419335636
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46187&attempt_id=98b17f7a-4a41-49b8-b1c1-9863a6c12db1)

Attempted: python27Packages.pyslurm, python36Packages.pyslurm

Partial log (click to expand)
```
/build/source
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/aynpdp95n044hl2gxjkpsy4xd8mbijk4-python3.6-pyslurm-20180811
shrinking /nix/store/aynpdp95n044hl2gxjkpsy4xd8mbijk4-python3.6-pyslurm-20180811/lib/python3.6/site-packages/pyslurm/pyslurm.cpython-36m-x86_64-linux-gnu.so
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/aynpdp95n044hl2gxjkpsy4xd8mbijk4-python3.6-pyslurm-20180811/lib
patching script interpreter paths in /nix/store/aynpdp95n044hl2gxjkpsy4xd8mbijk4-python3.6-pyslurm-20180811
checking for references to /build in /nix/store/aynpdp95n044hl2gxjkpsy4xd8mbijk4-python3.6-pyslurm-20180811...
/nix/store/1qy9906dnlfk494yw8gl4wrzwi99x9kj-python2.7-pyslurm-20180811
/nix/store/aynpdp95n044hl2gxjkpsy4xd8mbijk4-python3.6-pyslurm-20180811
```
