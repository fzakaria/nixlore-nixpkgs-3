From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.python-caja: 1.20.0 -> 1.20.1
Date: Wed, 24 Oct 2018 18:33:08 +0000
Message-ID: <49065.c432776962@nixpkgs.nixlore.dev>
In-Reply-To: <49065@nixpkgs.nixlore.dev>
References: <49065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49065#issuecomment-432776962
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49065&attempt_id=93ae284b-2352-4123-b2a5-f12a7bbd97e8)

Attempted: mate.python-caja

Partial log (click to expand)
```
make[1]: Leaving directory '/build/python-caja-1.20.1'
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/xx8k41jjnszz53sbiy5x6iqidvd8nii4-python-caja-1.20.1
shrinking /nix/store/xx8k41jjnszz53sbiy5x6iqidvd8nii4-python-caja-1.20.1/lib/caja/extensions-2.0/libcaja-python.so
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xx8k41jjnszz53sbiy5x6iqidvd8nii4-python-caja-1.20.1/lib
patching script interpreter paths in /nix/store/xx8k41jjnszz53sbiy5x6iqidvd8nii4-python-caja-1.20.1
checking for references to /build in /nix/store/xx8k41jjnszz53sbiy5x6iqidvd8nii4-python-caja-1.20.1...
/nix/store/xx8k41jjnszz53sbiy5x6iqidvd8nii4-python-caja-1.20.1
```
