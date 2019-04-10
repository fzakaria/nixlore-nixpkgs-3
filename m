From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flightgear & simgear: 2018.2.2 -> 2018.3.1
Date: Wed, 10 Apr 2019 00:29:05 +0000
Message-ID: <59236.rc273752629@nixpkgs.nixlore.dev>
In-Reply-To: <59236.patch.56219a599b65@nixpkgs.nixlore.dev>
References: <59236@nixpkgs.nixlore.dev> <59236.patch.56219a599b65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59236#discussion_r273752629
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/flightgear/default.nix b/pkgs/games/flightgear/default.nix
> @@ -6,8 +6,8 @@
>  }:
>  
>  let
> -  version = "2018.2.2";
> -  shortVersion = "2018.2";
> +  version = "2018.3.1";
> +  shortVersion = "2018.3";

Shouldn't there be a hash change below?
