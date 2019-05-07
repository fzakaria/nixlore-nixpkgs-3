From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doge: init at 3.5.0
Date: Tue, 07 May 2019 13:10:46 +0000
Message-ID: <61065.rc281620792@nixpkgs.nixlore.dev>
In-Reply-To: <61065.patch.d557938feebb@nixpkgs.nixlore.dev>
References: <61065@nixpkgs.nixlore.dev> <61065.patch.d557938feebb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61065#discussion_r281620792
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6282,7 +6282,6 @@ in
>  
>    volume_key = callPackage ../development/libraries/volume-key { };
>  
> -  vorbisgain = callPackage ../tools/misc/vorbisgain { };

I don't think that this line is a good idea to remove ;)
