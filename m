From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Ruby gem home
Date: Wed, 21 Sep 2016 21:24:36 +0000
Message-ID: <18792.rc79936146@nixpkgs.nixlore.dev>
In-Reply-To: <18792.rc79928943@nixpkgs.nixlore.dev>
References: <18792@nixpkgs.nixlore.dev> <18792.rc79928943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18792#discussion_r79936146
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/ruby/parse_version.nix b/pkgs/development/interpreters/ruby/parse_version.nix
> @@ -0,0 +1,91 @@
> +# Contains the ruby version heuristics
> +{ lib }:
> +with lib;
> +let
> +  parseVersion = versionStr:
> +    let
> +      pair = splitString "-" versionStr;

I guess it does not matter unless somebody split text files.
