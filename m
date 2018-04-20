From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitweb: add gitwebTheme option
Date: Fri, 20 Apr 2018 17:30:59 +0000
Message-ID: <38918.rc183119519@nixpkgs.nixlore.dev>
In-Reply-To: <38918.patch.9029ed933c69@nixpkgs.nixlore.dev>
References: <38918@nixpkgs.nixlore.dev> <38918.patch.9029ed933c69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38918#discussion_r183119519
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/gitweb.nix b/nixos/modules/services/web-servers/nginx/gitweb.nix
> @@ -38,11 +41,10 @@ in
>  
>      services.nginx = {
>        virtualHosts.default = {
> -        locations."/gitweb/" = {
> -          root = "${pkgs.git}/share";
> -          tryFiles = "$uri @gitweb";

Is this no longer needed?
