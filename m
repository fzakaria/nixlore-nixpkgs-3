From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] httplz: init at 1.5.0
Date: Sat, 27 Apr 2019 05:20:08 +0000
Message-ID: <60304.rc279143744@nixpkgs.nixlore.dev>
In-Reply-To: <60304.rc279143319@nixpkgs.nixlore.dev>
References: <60304@nixpkgs.nixlore.dev> <60304.rc279143319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60304#discussion_r279143744
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1689,6 +1689,8 @@ in
>  
>    nx-libs = callPackage ../tools/X11/nx-libs { };
>  
> +  httplz = callPackage ../tools/networking/httplz { };

Done
