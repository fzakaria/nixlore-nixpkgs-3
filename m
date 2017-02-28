From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] epson-escpr: 1.6.8 -> 1.6.12
Date: Tue, 28 Feb 2017 10:39:38 +0000
Message-ID: <23249.rc103424574@nixpkgs.nixlore.dev>
In-Reply-To: <23249.patch.af93c9639aeb@nixpkgs.nixlore.dev>
References: <23249@nixpkgs.nixlore.dev> <23249.patch.af93c9639aeb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23249#discussion_r103424574
X-GitHub-Login: joachifm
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

This ought to be moved to the manual, imo, it's not discoverable in this form.
