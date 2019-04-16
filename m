From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] purescript: upgrade to 0.12.5
Date: Tue, 16 Apr 2019 16:40:47 +0000
Message-ID: <59589.rc275891561@nixpkgs.nixlore.dev>
In-Reply-To: <59589.patch.ccf59c0ac2c2@nixpkgs.nixlore.dev>
References: <59589@nixpkgs.nixlore.dev> <59589.patch.ccf59c0ac2c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59589#discussion_r275891561
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/purescript/purescript/default.nix b/pkgs/development/compilers/purescript/purescript/default.nix
> @@ -18,19 +18,19 @@ let
>  
>  in stdenv.mkDerivation rec {
>    name = "purs-simple";
> -  version = "v0.12.4";
> +  version = "v0.12.5";

The `version` should not start with a `v`.
