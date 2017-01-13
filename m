From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Normalize bootstrapping
Date: Fri, 13 Jan 2017 18:05:01 +0000
Message-ID: <21415.rc96041738@nixpkgs.nixlore.dev>
In-Reply-To: <21415.patch.3e197f7d8113@nixpkgs.nixlore.dev>
References: <21415@nixpkgs.nixlore.dev> <21415.patch.3e197f7d8113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21415#discussion_r96041738
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/default.nix b/pkgs/top-level/default.nix
> @@ -23,9 +23,10 @@
> [...]
>    config ? {}
>  
> -, # The standard environment for building packages, or rather a function
> -  # providing it. See below for the arguments given to that function.
> -  stdenvFunc ? import ../stdenv
> +, # A function booting the final package set for a specific standard
> +  # environment. See below for the arguments given to that function,
> +  # the the type of list it returns.

"the the"?
