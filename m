From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add some ARM platforms
Date: Fri, 21 Apr 2017 02:55:12 +0000
Message-ID: <25035.rc112600484@nixpkgs.nixlore.dev>
In-Reply-To: <25035.patch.127347f1fd69@nixpkgs.nixlore.dev>
References: <25035@nixpkgs.nixlore.dev> <25035.patch.127347f1fd69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25035#discussion_r112600484
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/platforms.nix b/lib/systems/platforms.nix
> @@ -307,6 +340,43 @@ rec {
> [...]
> +    gcc = {
> +      cpu = "cortex-a9";
> +      fpu = "vfpv3";
> +      float = "hard";
> +    };
> +  };
> +
> +  utilite = {

Unrelated to your review, but do you have a NixOS config for utilite too? I have one and have been wondering if I can install NixOS on it easily
