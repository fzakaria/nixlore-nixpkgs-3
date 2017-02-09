From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] top-level: Allow nixpkgs to take localSystem directly
Date: Thu, 09 Feb 2017 01:40:22 +0000
Message-ID: <22575.rc100214820@nixpkgs.nixlore.dev>
In-Reply-To: <22575.patch.8cd4c31d6b8c@nixpkgs.nixlore.dev>
References: <22575@nixpkgs.nixlore.dev> <22575.patch.8cd4c31d6b8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22575#discussion_r100214820
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/default.nix b/pkgs/top-level/default.nix
> @@ -27,12 +33,9 @@
>    overlays ? []
>  
>  , # A function booting the final package set for a specific standard
> -  # environment. See below for the arguments given to that function,
> -  # the type of list it returns.
> +  # environment. See below for the arguments given to that function, the type of

Why is this change made?
