From: "greizgh" <greizgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mumble,murmur: 1.2.19 -> 1.3.0
Date: Sat, 28 Sep 2019 14:02:30 +0000
Message-ID: <68800.rc329311355@nixpkgs.nixlore.dev>
In-Reply-To: <68800.rc329236212@nixpkgs.nixlore.dev>
References: <68800@nixpkgs.nixlore.dev> <68800.rc329236212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68800#discussion_r329311355
X-GitHub-Login: greizgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -437,10 +437,6 @@ mapAliases ({
>      gst-plugins-ugly = pkgs.gst-plugins-ugly;
>    };
>  
> -  # added 2019-08-01
> -  mumble_git = pkgs.mumble_rc;
> -  murmur_git = pkgs.murmur_rc;

Thank you for your feedback, aliases have been re-added.
