From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] discover: init at 5.15.3
Date: Fri, 09 Feb 2018 12:52:02 +0000
Message-ID: <34756.rc167219449@nixpkgs.nixlore.dev>
In-Reply-To: <34756.patch.e3f31092a970@nixpkgs.nixlore.dev>
References: <34756@nixpkgs.nixlore.dev> <34756.patch.e3f31092a970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34756#discussion_r167219449
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15009,7 +15009,7 @@ with pkgs;
>    inherit (gnome3) evince;
>    evolution_data_server = gnome3.evolution_data_server;
>  
> -  keepass = callPackage ../applications/misc/keepass { 
> +  keepass = callPackage ../applications/misc/keepass {

I'm all for removing trailing whitespace, but probably best to do so separately.
