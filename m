From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] aspell: add all missing official dictionaries
Date: Sat, 05 Jan 2019 11:53:10 +0000
Message-ID: <53143.rc245475708@nixpkgs.nixlore.dev>
In-Reply-To: <53143.rc244638785@nixpkgs.nixlore.dev>
References: <53143@nixpkgs.nixlore.dev> <53143.rc244638785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53143#discussion_r245475708
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/aspell/default.nix b/pkgs/development/libraries/aspell/default.nix
> @@ -2,6 +2,17 @@
>  , searchNixProfiles ? true
>  }:
>  
> +let
> +
> +  # Source for u-deva.cmap and u-deva.cset: use the Marathi
> +  # dictionary like Debian does.
> +  devaMapsSource = fetchTarball {

Ok, thanks, I’ll try it out.
