From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm: make libLLVM.so instead of many .so files
Date: Tue, 02 Feb 2016 07:12:47 +0000
Message-ID: <12759.c178415882@nixpkgs.nixlore.dev>
In-Reply-To: <12759@nixpkgs.nixlore.dev>
References: <12759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12759#issuecomment-178415882
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What is `"-DLLVM_DYLIB_EXPORT_ALL=ON"` for? I haven't found it in [the docs](http://llvm.org/docs/CMake.html).
