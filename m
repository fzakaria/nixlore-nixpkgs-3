From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Add papis: 0.5.0
Date: Sat, 03 Feb 2018 08:47:25 +0000
Message-ID: <32760.rc165809103@nixpkgs.nixlore.dev>
In-Reply-To: <32760.patch.1192fd7c776a@nixpkgs.nixlore.dev>
References: <32760@nixpkgs.nixlore.dev> <32760.patch.1192fd7c776a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32760#discussion_r165809103
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -13506,13 +13512,13 @@ in {
>  
>  
>    vobject = buildPythonPackage rec {
> -    version = "0.9.3";
> +    version = "0.9.5";

I've pushed this commit to master (even though this expression should be moved).
