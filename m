From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] faust 1 and 2 update, plus adapt affected pkgs
Date: Sun, 30 Oct 2016 18:21:04 +0000
Message-ID: <19992.rc85665668@nixpkgs.nixlore.dev>
In-Reply-To: <19992.patch.f63c179b0b0e@nixpkgs.nixlore.dev>
References: <19992@nixpkgs.nixlore.dev> <19992.patch.f63c179b0b0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19992#discussion_r85665668
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -13594,6 +13586,19 @@ in
>  
>    lyx = callPackage ../applications/misc/lyx { };
>  
> +  magnetophonDSP = {

now you do want to group them like this? 
https://github.com/NixOS/nixpkgs/pull/17215#issuecomment-235880114
