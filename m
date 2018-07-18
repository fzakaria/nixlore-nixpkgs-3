From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsvm: 3.22 -> 3.23
Date: Wed, 18 Jul 2018 18:44:45 +0000
Message-ID: <43753.c406034554@nixpkgs.nixlore.dev>
In-Reply-To: <43753@nixpkgs.nixlore.dev>
References: <43753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43753#issuecomment-406034554
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43753&attempt_id=08ee5bd8-237b-42cf-8f03-a70f0cbf21c0)

Attempted: libsvm

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/27wjnq5g61970w790rqscpdciw2q718s-libsvm-3.23
shrinking /nix/store/27wjnq5g61970w790rqscpdciw2q718s-libsvm-3.23/lib/libsvm.2.so
shrinking /nix/store/27wjnq5g61970w790rqscpdciw2q718s-libsvm-3.23/bin/svm-scale
shrinking /nix/store/27wjnq5g61970w790rqscpdciw2q718s-libsvm-3.23/bin/svm-predict
shrinking /nix/store/27wjnq5g61970w790rqscpdciw2q718s-libsvm-3.23/bin/svm-train
strip is /nix/store/90vmpr41dzsx350k5argycaf693hnl1l-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/27wjnq5g61970w790rqscpdciw2q718s-libsvm-3.23/lib  /nix/store/27wjnq5g61970w790rqscpdciw2q718s-libsvm-3.23/bin
patching script interpreter paths in /nix/store/27wjnq5g61970w790rqscpdciw2q718s-libsvm-3.23
checking for references to /build in /nix/store/27wjnq5g61970w790rqscpdciw2q718s-libsvm-3.23...
/nix/store/27wjnq5g61970w790rqscpdciw2q718s-libsvm-3.23
```
