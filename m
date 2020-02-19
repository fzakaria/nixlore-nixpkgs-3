From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] heatseeker: 1.5.1 -> 1.7.1
Date: Wed, 19 Feb 2020 22:57:23 +0000
Message-ID: <80539.rc381595783@nixpkgs.nixlore.dev>
In-Reply-To: <80539.patch.1281ae3613ea@nixpkgs.nixlore.dev>
References: <80539@nixpkgs.nixlore.dev> <80539.patch.1281ae3613ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80539#discussion_r381595783
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/heatseeker/default.nix b/pkgs/tools/misc/heatseeker/default.nix
> @@ -1,28 +1,34 @@
> [...]
>    # some tests require a tty, this variable turns them off for Travis CI,
>    # which we can also make use of
>    TRAVIS = "true";
>  
> -  meta = with stdenv.lib; {
> +  meta = with lib; {
>      description = "A general-purpose fuzzy selector";
>      homepage = https://github.com/rschmitt/heatseeker;

Might as well also quote this while you're here, for https://github.com/NixOS/rfcs/pull/45, though the nixpkgs-update bot is soon to start doing this automatically if a human doesn't (https://github.com/ryantm/nixpkgs-update/pull/146).
