From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Darwin caffe
Date: Thu, 16 Aug 2018 02:55:17 +0000
Message-ID: <44616.c413408179@nixpkgs.nixlore.dev>
In-Reply-To: <44616@nixpkgs.nixlore.dev>
References: <44616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44616#issuecomment-413408179
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44616&attempt_id=0eddbf40-311e-442f-9143-adcd7f3f70a8)

Attempted: caffe

Partial log (click to expand)
```
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/bqhl4k80hn3jlijg6bikbfs3ffzmw3qq-caffe-1.0-bin/bin
patching script interpreter paths in /nix/store/bqhl4k80hn3jlijg6bikbfs3ffzmw3qq-caffe-1.0-bin
checking for references to /build in /nix/store/bqhl4k80hn3jlijg6bikbfs3ffzmw3qq-caffe-1.0-bin...
shrinking RPATHs of ELF executables and libraries in /nix/store/m82p68lvqmz81fpbdkrnyar7032ssvw5-caffe-1.0
shrinking /nix/store/m82p68lvqmz81fpbdkrnyar7032ssvw5-caffe-1.0/lib/libcaffe.so.1.0.0
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/m82p68lvqmz81fpbdkrnyar7032ssvw5-caffe-1.0/lib
patching script interpreter paths in /nix/store/m82p68lvqmz81fpbdkrnyar7032ssvw5-caffe-1.0
checking for references to /build in /nix/store/m82p68lvqmz81fpbdkrnyar7032ssvw5-caffe-1.0...
```
