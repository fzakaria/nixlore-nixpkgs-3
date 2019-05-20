From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Package some DNS security tools
Date: Mon, 20 May 2019 11:49:00 +0000
Message-ID: <61714.rc285551425@nixpkgs.nixlore.dev>
In-Reply-To: <61714.rc285425476@nixpkgs.nixlore.dev>
References: <61714@nixpkgs.nixlore.dev> <61714.rc285425476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61714#discussion_r285551425
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -11426,6 +11426,18 @@ let
>      };
>    };
>  
> +  NetNetmask = buildPerlPackage rec {
> +    name = "Net-Netmask-1.9104";

I can change it but the rest of this file keeps things compact (less SLOC).
other perl packages are defined like this and are properly referenced by Repology like NetIP just above:
https://repology.org/project/perl:net-ip/versions
