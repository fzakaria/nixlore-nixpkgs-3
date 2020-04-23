From: "chrbauer" <chrbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix haskellPackages.headed-megaparsec
Date: Thu, 23 Apr 2020 06:58:30 +0000
Message-ID: <85847.rc413559879@nixpkgs.nixlore.dev>
In-Reply-To: <85847.rc413542434@nixpkgs.nixlore.dev>
References: <85847@nixpkgs.nixlore.dev> <85847.rc413542434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85847#discussion_r413559879
X-GitHub-Login: chrbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1505,4 +1505,6 @@ self: super: {
>    # Test suite requires running a database server. Testing is done upstream.
>    hasql-pool = dontCheck super.hasql-pool;
>  
> +  headed-megaparsec = addBuildDepend super.headed-megaparsec super.selective_0_4_1;

Done
