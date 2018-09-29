From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lc0: init at 0.18.0-rc1
Date: Sat, 29 Sep 2018 01:51:19 +0000
Message-ID: <47392.rc221411564@nixpkgs.nixlore.dev>
In-Reply-To: <47392.patch.83b1e4dbc628@nixpkgs.nixlore.dev>
References: <47392@nixpkgs.nixlore.dev> <47392.patch.83b1e4dbc628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47392#discussion_r221411564
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20053,6 +20053,27 @@ with pkgs;
>  
>    kobodeluxe = callPackage ../games/kobodeluxe { };
>  
> +  lc0-cuda = callPackage ../games/lc0 {

I think it makes sense to do a "vanilla" lc0 and then do these others as overrides.
