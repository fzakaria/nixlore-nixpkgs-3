From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix Darwin stdenv to work on Sierra
Date: Wed, 12 Oct 2016 18:12:16 +0000
Message-ID: <19470.rc83065563@nixpkgs.nixlore.dev>
In-Reply-To: <19470.rc83065137@nixpkgs.nixlore.dev>
References: <19470@nixpkgs.nixlore.dev> <19470.rc83065137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19470#discussion_r83065563
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/Libsystem/default.nix b/pkgs/os-specific/darwin/apple-source-releases/Libsystem/default.nix
> @@ -56,9 +56,40 @@ appleDerivation rec {
>      # The startup object files
>      cp ${Csu}/lib/* $out/lib
>  
> -    # OMG impurity

It is, yeah.
