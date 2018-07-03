From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qiskit: 0.5.4 -> 0.5.5
Date: Tue, 03 Jul 2018 10:09:23 +0000
Message-ID: <42901.c402091028@nixpkgs.nixlore.dev>
In-Reply-To: <42901@nixpkgs.nixlore.dev>
References: <42901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42901#issuecomment-402091028
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42901&attempt_id=8dd10268-0216-48bc-a45e-14c942459840)

Attempted: python36Packages.qiskit

Partial log (click to expand)
```
Installing collected packages: qiskit
Successfully installed qiskit-0.5.5
/build/qiskit-0.5.5
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/azav8j3a9n1kcwhlw5c2i1xr6jk3c0xl-python3.6-qiskit-0.5.5
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/azav8j3a9n1kcwhlw5c2i1xr6jk3c0xl-python3.6-qiskit-0.5.5/lib
patching script interpreter paths in /nix/store/azav8j3a9n1kcwhlw5c2i1xr6jk3c0xl-python3.6-qiskit-0.5.5
checking for references to /build in /nix/store/azav8j3a9n1kcwhlw5c2i1xr6jk3c0xl-python3.6-qiskit-0.5.5...
/nix/store/azav8j3a9n1kcwhlw5c2i1xr6jk3c0xl-python3.6-qiskit-0.5.5
```
