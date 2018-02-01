From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] llvm 6: init
Date: Thu, 01 Feb 2018 18:07:45 +0000
Message-ID: <34457.rc165440445@nixpkgs.nixlore.dev>
In-Reply-To: <34457.patch.ab0a72a33d9c@nixpkgs.nixlore.dev>
References: <34457@nixpkgs.nixlore.dev> <34457.patch.ab0a72a33d9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34457#discussion_r165440445
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6314,13 +6315,16 @@ with pkgs;
> [...]
>    lldb = llvmPackages.lldb;
>    lldb_4 = llvmPackages_4.lldb;
>    lldb_5 = llvmPackages_5.lldb;
> +  lldb_6 = llvmPackages_6.lldb;
>  
>    llvm = llvmPackages.llvm;
>  
> +  llvm_6  = llvmPackages_6.llvm;

Should we keep exposing all of these top-level?
