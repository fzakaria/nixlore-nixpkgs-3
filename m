From: "andrewrk" <andrewrk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm: make libLLVM.so instead of many .so files
Date: Tue, 08 Mar 2016 21:54:43 +0000
Message-ID: <12759.c193984160@nixpkgs.nixlore.dev>
In-Reply-To: <12759@nixpkgs.nixlore.dev>
References: <12759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12759#issuecomment-193984160
X-GitHub-Login: andrewrk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LLVM 3.8.0 is released: http://llvm.org/releases/3.8.0/docs/ReleaseNotes.html

From the release notes:

> Optional support for linking clang and the LLVM tools with a single libLLVM shared library. To enable this, pass -DLLVM_LINK_LLVM_DYLIB=ON to CMake. See Building LLVM with CMake for more details.

Perhaps in the llvm_38 package we could enable this option?
