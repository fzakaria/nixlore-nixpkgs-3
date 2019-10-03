From: "sshisk" <sshisk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nginx service: add nested locations support
Date: Thu, 03 Oct 2019 10:19:12 +0000
Message-ID: <40303.rc330965799@nixpkgs.nixlore.dev>
In-Reply-To: <40303.rc326810375@nixpkgs.nixlore.dev>
References: <40303@nixpkgs.nixlore.dev> <40303.rc326810375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40303#discussion_r330965799
X-GitHub-Login: sshisk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/location-options.nix b/nixos/modules/services/web-servers/nginx/location-options.nix
> @@ -7,6 +7,7 @@
>  
>  with lib;
>  
> +let self =

You are right, I forgot to actually use `self`. Fixed that.
