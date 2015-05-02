From: "nomosyn" <nomosyn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?error:_build_of_=E2=80=98/nix/store/xnakspm8z2k7c0gs88afzkizs5i?= =?utf-8?q?83627-git-2.3.6.drv=E2=80=99_failed?=
Date: Sat, 02 May 2015 20:54:25 +0000
Message-ID: <7664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7664
X-GitHub-Login: nomosyn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

![capture d ecran 2015-03-20 a 19 44 18](https://cloud.githubusercontent.com/assets/2693150/6758603/8c764e60-cf39-11e4-9e8a-ecab4b2e8136.png)

```
$ cd .../nixpkgs

$ git rev-parse HEAD
ebe3802a8f117989251f1af32ad0397e9c236c60

$ nix-env -u

... [stuff] ...
make[1]: *** Waiting for unfinished jobs....
[ 31%] Building CXX object unittests/Support/CMakeFiles/SupportTests.dir/SpecialCaseListTest.cpp.o
[ 31%] Building CXX object unittests/Support/CMakeFiles/SupportTests.dir/StreamingMemoryObject.cpp.o
[ 31%] Building CXX object unittests/Support/CMakeFiles/SupportTests.dir/StringPool.cpp.o
[ 31%] Building CXX object unittests/Support/CMakeFiles/SupportTests.dir/SwapByteOrderTest.cpp.o
[ 31%] Building CXX object unittests/Support/CMakeFiles/SupportTests.dir/ThreadLocalTest.cpp.o
[ 31%] Building CXX object unittests/Support/CMakeFiles/SupportTests.dir/TimeValueTest.cpp.o
[ 31%] Building CXX object unittests/Support/CMakeFiles/SupportTests.dir/UnicodeTest.cpp.o
[ 31%] Building CXX object unittests/Support/CMakeFiles/SupportTests.dir/YAMLIOTest.cpp.o
[ 31%] Building CXX object unittests/Support/CMakeFiles/SupportTests.dir/YAMLParserTest.cpp.o
[ 31%] Building CXX object unittests/Support/CMakeFiles/SupportTests.dir/formatted_raw_ostream_test.cpp.o
[ 31%] Building CXX object unittests/Support/CMakeFiles/SupportTests.dir/raw_ostream_test.cpp.o
Linking CXX executable SupportTests
[ 31%] Built target SupportTests
make: *** [all] Error 2
make: INTERNAL: Exiting with 2 jobserver tokens available; should be 4!
builder for ‘/nix/store/ssk9pmpx5sk8blw9p3lc4rk93rpbcrwy-llvm-3.6.0.drv’ failed with exit code 2
cannot build derivation ‘/nix/store/4y12gzq8bqwfwl8yicrhyj3b2snhn34m-clang-3.6.0.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/c1r3cdsk8w0nw6r5wbd80gg3yin0ygpi-clang-wrapper-3.6.0.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/xgwqcd33skd84njl4nq0l9dd4ss9hqrh-ghc-7.10.1.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/pic8pjh921sbynz76z79l8p7w2faqh0y-stdenv-darwin-boot-3.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/xnakspm8z2k7c0gs88afzkizs5i83627-git-2.3.6.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/xnakspm8z2k7c0gs88afzkizs5i83627-git-2.3.6.drv’ failed
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7664
