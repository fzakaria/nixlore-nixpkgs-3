From: "bzizou" <bzizou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cd-hit: init at 4.8.1
Date: Thu, 13 Jun 2019 12:45:46 +0000
Message-ID: <58362.rc293357857@nixpkgs.nixlore.dev>
In-Reply-To: <58362.rc292715155@nixpkgs.nixlore.dev>
References: <58362@nixpkgs.nixlore.dev> <58362.rc292715155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58362#discussion_r293357857
X-GitHub-Login: bzizou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -16460,6 +16460,19 @@ let
>      };
>    };
>  
> +  TextNSP = buildPerlPackage rec {

ok!
