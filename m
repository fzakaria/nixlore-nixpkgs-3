From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faust: 2.0.a51 -> 2.1.0
Date: Fri, 16 Jun 2017 12:13:56 +0000
Message-ID: <26633.rc122427677@nixpkgs.nixlore.dev>
In-Reply-To: <26633.patch.74db22ab8296@nixpkgs.nixlore.dev>
References: <26633@nixpkgs.nixlore.dev> <26633.patch.74db22ab8296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26633#discussion_r122427677
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/faust/faust2.nix b/pkgs/applications/audio/faust/faust2.nix
> @@ -16,11 +16,13 @@ with stdenv.lib.strings;
>  
>  let
>  
> -  version = "2.0.a51";
> +  version = "2-1-0";

While upstream uses this tag, I don't think this is a valid version for in Nixpkgs and so recommend to use instead "2.1.0".
