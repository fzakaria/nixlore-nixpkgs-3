From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] llvm 3.9: Download and build Polly
Date: Tue, 06 Dec 2016 16:22:23 +0000
Message-ID: <20941.rc91113506@nixpkgs.nixlore.dev>
In-Reply-To: <20941.patch.5cb65af1aad4@nixpkgs.nixlore.dev>
References: <20941@nixpkgs.nixlore.dev> <20941.patch.5cb65af1aad4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20941#discussion_r91113506
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/3.9/clang/default.nix b/pkgs/development/compilers/llvm/3.9/clang/default.nix
> @@ -26,7 +28,7 @@ let
>  
>      postPatch = ''
>        sed -i -e 's/Args.hasArg(options::OPT_nostdlibinc)/true/' lib/Driver/Tools.cpp
> -      sed -i -e 's/DriverArgs.hasArg(options::OPT_nostdlibinc)/true/' lib/Driver/ToolChains.cpp
> +      sed -i -e 's/DriverArgs.hasArg(options::OPT_nostdlibinc)/true/' lib/Driver/ToolChains.cpp

whitespace!
