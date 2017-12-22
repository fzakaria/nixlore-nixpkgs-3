From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] winusb: unstable-2017-01-30 -> woeusb 3.1.4
Date: Fri, 22 Dec 2017 08:06:08 +0000
Message-ID: <32965.rc158444790@nixpkgs.nixlore.dev>
In-Reply-To: <32965.patch.4ef36bf65494@nixpkgs.nixlore.dev>
References: <32965@nixpkgs.nixlore.dev> <32965.patch.4ef36bf65494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32965#discussion_r158444790
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5216,7 +5216,8 @@ with pkgs;
>  
>    which = callPackage ../tools/system/which { };
>  
> -  winusb = callPackage ../tools/misc/winusb { };
> +  woeusb = callPackage ../tools/misc/woeusb { };
> +  winusb = woeusb; # renamed June 2017

Does this alias belong in aliases.nix?
