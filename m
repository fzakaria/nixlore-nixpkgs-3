From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mps-youtube: 0.2.8 -> unstable-2020-01-28
Date: Tue, 18 Feb 2020 17:32:51 +0000
Message-ID: <80269.rc380825803@nixpkgs.nixlore.dev>
In-Reply-To: <80269.rc380708624@nixpkgs.nixlore.dev>
References: <80269@nixpkgs.nixlore.dev> <80269.rc380708624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80269#discussion_r380825803
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -6383,7 +6383,7 @@ in {
>  
>    maildir-deduplicate = callPackage ../development/python-modules/maildir-deduplicate { };
>  
> -  mps-youtube = callPackage ../development/python-modules/mps-youtube { };
> +  mps-youtube = throw "mps-youtube has moved to all-packages, and is no longer available as a python module.";

Right, so no alias or warning at all. Maybe not the best UI, but easiest for Nixpkgs maintainers. I like that.
