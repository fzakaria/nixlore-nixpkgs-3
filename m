From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsvm: 3.20 -> 3.22
Date: Fri, 09 Mar 2018 07:37:04 +0000
Message-ID: <36613.c371736576@nixpkgs.nixlore.dev>
In-Reply-To: <36613@nixpkgs.nixlore.dev>
References: <36613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36613#issuecomment-371736576
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36613&attempt_id=6c19d299-2619-4d94-9c2e-80e8bac52800)

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/dkgbd7ryqyfl69l0wflqrpjwd85incgm-libsvm-3.22
shrinking /nix/store/dkgbd7ryqyfl69l0wflqrpjwd85incgm-libsvm-3.22/bin/svm-predict
shrinking /nix/store/dkgbd7ryqyfl69l0wflqrpjwd85incgm-libsvm-3.22/bin/svm-train
shrinking /nix/store/dkgbd7ryqyfl69l0wflqrpjwd85incgm-libsvm-3.22/bin/svm-scale
shrinking /nix/store/dkgbd7ryqyfl69l0wflqrpjwd85incgm-libsvm-3.22/lib/libsvm.2.so
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/dkgbd7ryqyfl69l0wflqrpjwd85incgm-libsvm-3.22/lib  /nix/store/dkgbd7ryqyfl69l0wflqrpjwd85incgm-libsvm-3.22/bin
patching script interpreter paths in /nix/store/dkgbd7ryqyfl69l0wflqrpjwd85incgm-libsvm-3.22
checking for references to /build in /nix/store/dkgbd7ryqyfl69l0wflqrpjwd85incgm-libsvm-3.22...
/nix/store/dkgbd7ryqyfl69l0wflqrpjwd85incgm-libsvm-3.22
```
