From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: llvmPackages_7.compiler-rt fails to produce output path on armv7l
Date: Sat, 09 May 2020 09:50:34 +0000
Message-ID: <87266.c626139605@nixpkgs.nixlore.dev>
In-Reply-To: <87266@nixpkgs.nixlore.dev>
References: <87266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87266#issuecomment-626139605
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried but it fails with this error now:

```
CMake Error at cmake/Modules/AddCompilerRT.cmake:273 (add_library):
  No SOURCES given to target: clang_rt.builtins-armv7l
Call Stack (most recent call first):
  lib/builtins/CMakeLists.txt:602 (add_compiler_rt_runtime)
```

I guess it can't find a default target for armv7l somehow?

Not really familiar with cmake unfortunately
