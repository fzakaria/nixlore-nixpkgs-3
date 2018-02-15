From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] caffe2: init at 0.8.1
Date: Thu, 15 Feb 2018 15:13:13 +0000
Message-ID: <34956.c365956689@nixpkgs.nixlore.dev>
In-Reply-To: <34956@nixpkgs.nixlore.dev>
References: <34956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34956#issuecomment-365956689
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34956&attempt_id=1aa39b34-4222-4ba0-aa92-0516a914859a)

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/rx3s0kfjpk076pd96lnzdywi28qdz4a6-caffe2-0.8.1-bin/bin 
patching script interpreter paths in /nix/store/rx3s0kfjpk076pd96lnzdywi28qdz4a6-caffe2-0.8.1-bin
checking for references to /tmp/nix-build-caffe2-0.8.1.drv-0 in /nix/store/rx3s0kfjpk076pd96lnzdywi28qdz4a6-caffe2-0.8.1-bin...
shrinking RPATHs of ELF executables and libraries in /nix/store/2frqn70sig3n5v7dyicm70ng0z2ppfvn-caffe2-0.8.1
shrinking /nix/store/2frqn70sig3n5v7dyicm70ng0z2ppfvn-caffe2-0.8.1/caffe2/python/caffe2_pybind11_state.so
shrinking /nix/store/2frqn70sig3n5v7dyicm70ng0z2ppfvn-caffe2-0.8.1/lib/libCaffe2_CPU.so
strip is /nix/store/5qj61lcvzlap87rf6blvf8p577d482bv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/2frqn70sig3n5v7dyicm70ng0z2ppfvn-caffe2-0.8.1/lib 
patching script interpreter paths in /nix/store/2frqn70sig3n5v7dyicm70ng0z2ppfvn-caffe2-0.8.1
checking for references to /tmp/nix-build-caffe2-0.8.1.drv-0 in /nix/store/2frqn70sig3n5v7dyicm70ng0z2ppfvn-caffe2-0.8.1...
```
