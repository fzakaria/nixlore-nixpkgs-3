From: "dywedir" <dywedir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adobe_flex_sdk: 4.0.0.14159 -> apache-flex-sdk: 4.16.1
Date: Fri, 01 Jun 2018 19:42:26 +0000
Message-ID: <41257.rc192496912@nixpkgs.nixlore.dev>
In-Reply-To: <41257.rc192490829@nixpkgs.nixlore.dev>
References: <41257@nixpkgs.nixlore.dev> <41257.rc192490829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41257#discussion_r192496912
X-GitHub-Login: dywedir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6113,7 +6113,7 @@ with pkgs;
>  
>    elmPackages = recurseIntoAttrs (callPackage ../development/compilers/elm { });
>  
> -  adobe_flex_sdk = callPackage ../development/compilers/adobe-flex-sdk { };

Done!
