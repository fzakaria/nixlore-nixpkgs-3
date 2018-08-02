From: "illegalprime" <illegalprime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libphonenumber: init at 8.9.9
Date: Thu, 02 Aug 2018 20:26:10 +0000
Message-ID: <43397.rc207361866@nixpkgs.nixlore.dev>
In-Reply-To: <43397.rc205984073@nixpkgs.nixlore.dev>
References: <43397@nixpkgs.nixlore.dev> <43397.rc205984073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43397#discussion_r207361866
X-GitHub-Login: illegalprime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4470,6 +4470,8 @@ with pkgs;
>  
>    phodav = callPackage ../tools/networking/phodav { };
>  
> +  phonenumber = callPackage ../development/libraries/libphonenumber { };

~~I thought this was alphabetical?~~ Never mind my brain messed up
