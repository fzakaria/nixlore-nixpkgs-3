From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nginx: expose generated config and allow nginx reloads
Date: Wed, 21 Aug 2019 16:32:58 +0000
Message-ID: <57429.rc316283643@nixpkgs.nixlore.dev>
In-Reply-To: <57429.rc316232826@nixpkgs.nixlore.dev>
References: <57429@nixpkgs.nixlore.dev> <57429.rc316232826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57429#discussion_r316283643
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -431,6 +435,16 @@ in
>          ";
>        };
>  
> +      enableReload = mkOption {
> +        default = false;

:thinking: Maybe I'm just too cautious to change default behavior. Would you like to do that? :grin:
