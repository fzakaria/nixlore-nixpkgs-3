From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nginx service: add nested locations support
Date: Fri, 20 Sep 2019 21:32:57 +0000
Message-ID: <40303.rc326810375@nixpkgs.nixlore.dev>
In-Reply-To: <40303.patch.36ee2688d059@nixpkgs.nixlore.dev>
References: <40303@nixpkgs.nixlore.dev> <40303.patch.36ee2688d059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40303#discussion_r326810375
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/location-options.nix b/nixos/modules/services/web-servers/nginx/location-options.nix
> @@ -7,6 +7,7 @@
>  
>  with lib;
>  
> +let self =

Why this?
