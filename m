From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages: update default 5 -> 6
Date: Fri, 07 Sep 2018 17:49:05 +0000
Message-ID: <39986.rc216037739@nixpkgs.nixlore.dev>
In-Reply-To: <39986.patch.c4b43a4e9ce8@nixpkgs.nixlore.dev>
References: <39986@nixpkgs.nixlore.dev> <39986.patch.c4b43a4e9ce8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39986#discussion_r216037739
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
> @@ -159,7 +159,7 @@ in rec {
>          dyld = bootstrapTools;
>        };
>  
> -      llvmPackages_5 = {
> +      llvmPackages_6 = {

Are you just getting rid of attributes for 5 here?
