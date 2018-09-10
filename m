From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix Antimony
Date: Mon, 10 Sep 2018 15:48:48 +0000
Message-ID: <46486.rc216374232@nixpkgs.nixlore.dev>
In-Reply-To: <46486.rc216373116@nixpkgs.nixlore.dev>
References: <46486@nixpkgs.nixlore.dev> <46486.rc216373116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46486#discussion_r216374232
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/antimony/default.nix b/pkgs/applications/graphics/antimony/default.nix
> @@ -1,29 +1,34 @@
> [...]
> +}:
>  
>  let
> -  gitRev    = "020910c25614a3752383511ede5a1f5551a8bd39";
> -  gitBranch = "master";
> +  gitRev    = "60a58688e552f12501980c4bdab034ab0f2ba059";
> +  gitBranch = "develop";
>    gitTag    = "0.9.3";

It's still used in line 39, I think it's used by the program to display the current version.
