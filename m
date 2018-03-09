From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsvm: 3.20 -> 3.22
Date: Fri, 09 Mar 2018 07:37:05 +0000
Message-ID: <36613.c371736578@nixpkgs.nixlore.dev>
In-Reply-To: <36613@nixpkgs.nixlore.dev>
References: <36613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36613#issuecomment-371736578
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36613&attempt_id=5f9937b3-fff6-449c-81f3-41b206a38453)

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/97a1nnpdah29fs3v274lnzk0hcyhncg3-libsvm-3.22
shrinking /nix/store/97a1nnpdah29fs3v274lnzk0hcyhncg3-libsvm-3.22/bin/svm-predict
shrinking /nix/store/97a1nnpdah29fs3v274lnzk0hcyhncg3-libsvm-3.22/bin/svm-train
shrinking /nix/store/97a1nnpdah29fs3v274lnzk0hcyhncg3-libsvm-3.22/bin/svm-scale
shrinking /nix/store/97a1nnpdah29fs3v274lnzk0hcyhncg3-libsvm-3.22/lib/libsvm.2.so
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/97a1nnpdah29fs3v274lnzk0hcyhncg3-libsvm-3.22/lib  /nix/store/97a1nnpdah29fs3v274lnzk0hcyhncg3-libsvm-3.22/bin 
patching script interpreter paths in /nix/store/97a1nnpdah29fs3v274lnzk0hcyhncg3-libsvm-3.22
checking for references to /tmp/nix-build-libsvm-3.22.drv-0 in /nix/store/97a1nnpdah29fs3v274lnzk0hcyhncg3-libsvm-3.22...
/nix/store/97a1nnpdah29fs3v274lnzk0hcyhncg3-libsvm-3.22
```
