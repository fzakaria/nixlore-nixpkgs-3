From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencollada: add license
Date: Thu, 02 Aug 2018 10:20:40 +0000
Message-ID: <44345.c409879683@nixpkgs.nixlore.dev>
In-Reply-To: <44345@nixpkgs.nixlore.dev>
References: <44345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44345#issuecomment-409879683
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44345&attempt_id=da6e6995-786d-440b-8433-c4d4d23ff63d)

Attempted: opencollada

Partial log (click to expand)
```
/build/source/Externals/MathMLSolver/src/AST/MathMLASTConstantExpression.cpp:28:9: warning: base class 'class MathML::AST::INode' should be explicitly initialized in the copy constructor [-Wextra]
         ConstantExpression::ConstantExpression( const ConstantExpression& ref )
         ^~~~~~~~~~~~~~~~~~
[ 22%] Linking CXX static library ../../lib/libMathMLSolver.a
[ 22%] Built target MathMLSolver_static
[ 22%] Linking CXX static library ../lib/libDAEValidatorLibrary.a
[ 22%] Built target DAEValidatorLibrary
make: *** [Makefile:130: all] Error 2
builder for '/nix/store/3s2fxymq2pkz89ivpajcm6a2k74yab9f-opencollada-1.6.63.drv' failed with exit code 2
error: build of '/nix/store/3s2fxymq2pkz89ivpajcm6a2k74yab9f-opencollada-1.6.63.drv' failed
```
