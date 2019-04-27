From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] httplz: init at 1.5.0
Date: Sat, 27 Apr 2019 04:55:42 +0000
Message-ID: <60304.rc279143319@nixpkgs.nixlore.dev>
In-Reply-To: <60304.patch.18821f199b41@nixpkgs.nixlore.dev>
References: <60304@nixpkgs.nixlore.dev> <60304.patch.18821f199b41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60304#discussion_r279143319
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1689,6 +1689,8 @@ in
>  
>    nx-libs = callPackage ../tools/X11/nx-libs { };
>  
> +  httplz = callPackage ../tools/networking/httplz { };

Put in the correct spot, alphabetically, please ;)
