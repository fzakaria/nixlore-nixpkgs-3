From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] itk: 5.0.0 -> 5.0.1
Date: Sun, 18 Aug 2019 13:32:13 +0000
Message-ID: <66567.c522322416@nixpkgs.nixlore.dev>
In-Reply-To: <66567@nixpkgs.nixlore.dev>
References: <66567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66567#issuecomment-522322416
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Getting closer...

```
Scanning dependencies of target SimpleITKTclsh
[ 97%] Building CXX object Wrapping/Tcl/CMakeFiles/SimpleITKTclsh.dir/SimpleITKTCL_wrap.cxx.o
[ 97%] Linking CXX executable bin/SimpleITKTclsh
Undefined symbols for architecture x86_64:
  "_Tcl_MainEx", referenced from:
      _main in SimpleITKTCL_wrap.cxx.o
ld: symbol(s) not found for architecture x86_64
clang-7: error: linker command failed with exit code 1 (use -v to see invocation)
```
