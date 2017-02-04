From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swift: init at 3.1
Date: Sat, 04 Feb 2017 03:23:57 +0000
Message-ID: <22098.rc99457867@nixpkgs.nixlore.dev>
In-Reply-To: <22098.patch.ecae31a50cf1@nixpkgs.nixlore.dev>
References: <22098@nixpkgs.nixlore.dev> <22098.patch.ecae31a50cf1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22098#discussion_r99457867
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/default.nix b/pkgs/development/compilers/swift/default.nix
> @@ -0,0 +1,251 @@
> [...]
> +    cp -r ${sources.llvm} llvm
> +    cp -r ${sources.compilerrt} compiler-rt
> +    cp -r ${sources.cmark} cmark
> +    cp -r ${sources.lldb} lldb
> +    cp -r ${sources.llbuild} llbuild
> +    cp -r ${sources.pm} swiftpm
> +    cp -r ${sources.xctest} swift-corelibs-xctest
> +    cp -r ${sources.foundation} swift-corelibs-foundation

Does the build automatically build all this stuff? I'm surprised to see these going in.
