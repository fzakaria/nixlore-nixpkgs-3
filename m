From: "andrewrk" <andrewrk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm: make libLLVM.so instead of many .so files
Date: Tue, 02 Feb 2016 08:09:26 +0000
Message-ID: <12759.c178437677@nixpkgs.nixlore.dev>
In-Reply-To: <12759@nixpkgs.nixlore.dev>
References: <12759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12759#issuecomment-178437677
X-GitHub-Login: andrewrk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What is "-DLLVM_DYLIB_EXPORT_ALL=ON" for? I haven't found it in the docs.

From CMakeLists.txt:

``` cmake
option(LLVM_DYLIB_EXPORT_ALL "Export all symbols from libLLVM.dylib (default is C API only" OFF)
```
