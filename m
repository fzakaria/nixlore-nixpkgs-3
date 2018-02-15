From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] caffe2: init at 0.8.1
Date: Thu, 15 Feb 2018 14:59:10 +0000
Message-ID: <34956.c365952324@nixpkgs.nixlore.dev>
In-Reply-To: <34956@nixpkgs.nixlore.dev>
References: <34956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34956#issuecomment-365952324
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34956&attempt_id=3feb7990-ed99-43ae-acbf-7a61db28e7e1)

Partial log (click to expand)
```
^
/nix/store/gk21pv5a8wwrj6frd5m283qjdvd1yvkn-clang-4.0.1/bin/../lib/clang/4.0.1/include/f16cintrin.h:46:1: note: previous definition is here
_cvtsh_ss(unsigned short __a)
^
1 error generated.
make[2]: *** [caffe2/perfkernels/CMakeFiles/Caffe2_perfkernels_avx2.dir/build.make:111: caffe2/perfkernels/CMakeFiles/Caffe2_perfkernels_avx2.dir/typed_axpy_avx2.cc.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:729: caffe2/perfkernels/CMakeFiles/Caffe2_perfkernels_avx2.dir/all] Error 2
make: *** [Makefile:141: all] Error 2
builder for '/nix/store/yyxdcxndr78ink7pb459q8a1r3njkkf1-caffe2-0.8.1.drv' failed with exit code 2
error: build of '/nix/store/yyxdcxndr78ink7pb459q8a1r3njkkf1-caffe2-0.8.1.drv' failed
```
