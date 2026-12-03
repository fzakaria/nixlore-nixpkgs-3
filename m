From: "fractuscontext" <fractuscontext@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fex: build DLLs for ARM64 Wine
Date: Thu, 03 Dec 2026 23:51:34 +0000
Message-ID: <596488.c7396079303@nixpkgs.nixlore.dev>
In-Reply-To: <596488@nixpkgs.nixlore.dev>
References: <596488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596488#issuecomment-7396079303
X-GitHub-Login: fractuscontext
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261203235134.hAqfy5QJUh0HHGuE8oSNtWF_DSarlNKrTX-sKB7oEB8@z>


> With ARM64EC as a cross-compilation target, the runtimes stuff can be dropped because we can build a sysroot out of the target’s stdenv. Most of the `postPatch` can be dropped as well because everything is laid out or configured the way Clang expects it to be. I’ve also confirmed it allows building on aarch64-linux.


> My hope is that this might also let us use LLVM from Nixpkgs to build Wine instead of relying on llvm-mingw’s binaries.

Nice, I’ll clean up this pkg if upstream is merged
