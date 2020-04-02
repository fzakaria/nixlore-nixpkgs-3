From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: add freedesktop/gnome/myself maintainers
Date: Thu, 02 Apr 2020 00:51:09 +0000
Message-ID: <84059.rc401992504@nixpkgs.nixlore.dev>
In-Reply-To: <84059@nixpkgs.nixlore.dev>
References: <84059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84059#discussion_r401992504
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/geoclue2.nix b/nixos/modules/services/desktops/geoclue2.nix
> @@ -60,6 +60,10 @@ let
>  in
>  {
>  
> +  meta = {
> +    maintainers = with maintainers; [ worldofpeace ];
> +  };
> +

already defined
```
attribute 'meta.maintainers' at /home/jon/.cache/nixpkgs-review/pr-84059/nixpkgs/nixos/modules/services/desktops/geoclue2.nix:271:3 already defined at /home/jon/.cache/nixpkgs-review/pr-84059/nixpkgs/nixos/modules/services/desktops/geoclue2.nix:64:5
```
