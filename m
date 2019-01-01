From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] aspell: add all missing official dictionaries
Date: Tue, 01 Jan 2019 14:38:28 +0000
Message-ID: <53143.rc244639312@nixpkgs.nixlore.dev>
In-Reply-To: <53143.rc244638785@nixpkgs.nixlore.dev>
References: <53143@nixpkgs.nixlore.dev> <53143.rc244638785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53143#discussion_r244639312
X-GitHub-Login: FRidh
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

Ah, I see. No, this is fine.
