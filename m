From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] itk: 4.13.0 -> 4.13.1
Date: Thu, 30 Aug 2018 23:37:55 +0000
Message-ID: <45827.c417501950@nixpkgs.nixlore.dev>
In-Reply-To: <45827@nixpkgs.nixlore.dev>
References: <45827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45827#issuecomment-417501950
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45827&attempt_id=99715f8d-2142-4335-9bd0-87c82084658e)

Attempted: itk

Partial log (click to expand)
```
shrinking /nix/store/imlg0jvyhkz4chvhi82bkm1hzb7d8pbc-itk-4.13.1/lib/libITKMesh-4.13.so.1
shrinking /nix/store/imlg0jvyhkz4chvhi82bkm1hzb7d8pbc-itk-4.13.1/lib/libitkgdcmDICT-4.13.so.1
shrinking /nix/store/imlg0jvyhkz4chvhi82bkm1hzb7d8pbc-itk-4.13.1/lib/libITKIOTransformHDF5-4.13.so.1
shrinking /nix/store/imlg0jvyhkz4chvhi82bkm1hzb7d8pbc-itk-4.13.1/lib/libITKIOTransformMINC-4.13.so.1
shrinking /nix/store/imlg0jvyhkz4chvhi82bkm1hzb7d8pbc-itk-4.13.1/lib/libitkgdcmcharls-4.13.so.1
shrinking /nix/store/imlg0jvyhkz4chvhi82bkm1hzb7d8pbc-itk-4.13.1/lib/libITKPolynomials-4.13.so.1
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/imlg0jvyhkz4chvhi82bkm1hzb7d8pbc-itk-4.13.1/lib  /nix/store/imlg0jvyhkz4chvhi82bkm1hzb7d8pbc-itk-4.13.1/bin
patching script interpreter paths in /nix/store/imlg0jvyhkz4chvhi82bkm1hzb7d8pbc-itk-4.13.1
checking for references to /build in /nix/store/imlg0jvyhkz4chvhi82bkm1hzb7d8pbc-itk-4.13.1...
```
