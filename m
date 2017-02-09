From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] top-level: Allow nixpkgs to take localSystem directly
Date: Thu, 09 Feb 2017 02:59:59 +0000
Message-ID: <22575.rc100222704@nixpkgs.nixlore.dev>
In-Reply-To: <22575.rc100214820@nixpkgs.nixlore.dev>
References: <22575@nixpkgs.nixlore.dev> <22575.rc100214820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22575#discussion_r100222704
X-GitHub-Login: Ericson2314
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

80 char consistency.
