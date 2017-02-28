From: "vipo" <vipo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] epson-escpr: 1.6.8 -> 1.6.12
Date: Tue, 28 Feb 2017 19:06:45 +0000
Message-ID: <23249.rc103528624@nixpkgs.nixlore.dev>
In-Reply-To: <23249.rc103424574@nixpkgs.nixlore.dev>
References: <23249@nixpkgs.nixlore.dev> <23249.rc103424574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23249#discussion_r103528624
X-GitHub-Login: vipo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/drivers/epson-escpr/default.nix b/pkgs/misc/drivers/epson-escpr/default.nix
> @@ -29,7 +30,14 @@ in
>  	    enable = true;
>  	    drivers = [ pkgs.epson-escpr ];
>  	  };
> -      '';
> +

This snippet is in this file for ages.

I agree that this ought to be moved to the manual which currently totally lacks any information about printing/CUPS/whatever. And I am not sure I am a right person to do that because I use NixOS for like 5 days and my NixOS knowledge is not deep enough :)
