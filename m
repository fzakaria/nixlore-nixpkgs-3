From: "jfrankenau" <jfrankenau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpx: init at 2.5.2
Date: Thu, 15 Mar 2018 23:41:19 +0000
Message-ID: <37150.rc174964523@nixpkgs.nixlore.dev>
In-Reply-To: <37150.patch.628f4e468a44@nixpkgs.nixlore.dev>
References: <37150@nixpkgs.nixlore.dev> <37150.patch.628f4e468a44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37150#discussion_r174964523
X-GitHub-Login: jfrankenau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15492,7 +15492,9 @@ with pkgs;
>    gpicview = callPackage ../applications/graphics/gpicview {
>      gtk2 = gtk2-x11;
>    };
> -
> +  
> +  gpx = callPackage ../applications/misc/gpx { };
> +

Trailing whitespace here.
