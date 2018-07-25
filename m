From: "adevress" <adevress@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] POWER9 architecture support : Add initial support to create a powerpc64le boostrap
Date: Wed, 25 Jul 2018 19:22:26 +0000
Message-ID: <44092.rc205232833@nixpkgs.nixlore.dev>
In-Reply-To: <44092.rc205142602@nixpkgs.nixlore.dev>
References: <44092@nixpkgs.nixlore.dev> <44092.rc205142602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44092#discussion_r205232833
X-GitHub-Login: adevress
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
> @@ -29,6 +29,13 @@ rec {
>      platform = platforms.aarch64-multiplatform;
>    };
>  
> +  powerpc64le-multiplatform = rec {
> +    config = "powerpc64le-unknown-linux-gnu";
> +    arch = "ppc64le";

I started to do this support on a nixpkgs of some month ago... let me remove that
