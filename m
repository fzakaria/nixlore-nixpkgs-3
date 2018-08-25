From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome3.gconf: re-add as a pointer to the removal PR
Date: Sat, 25 Aug 2018 18:12:16 +0000
Message-ID: <45571.rc212805112@nixpkgs.nixlore.dev>
In-Reply-To: <45571.rc212641238@nixpkgs.nixlore.dev>
References: <45571@nixpkgs.nixlore.dev> <45571.rc212641238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45571#discussion_r212805112
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/default.nix b/pkgs/desktops/gnome-3/default.nix
> @@ -399,6 +399,8 @@ lib.makeScope pkgs.newScope (self: with self; {
>  
>    gnome-packagekit = callPackage ./misc/gnome-packagekit { };
>  
> +  # TODO: remove this after 18.09 has forked off
> +  gconf = throw "gconf has been removed because it’s a pile of trash, see https://github.com/NixOS/nixpkgs/pull/43268";

~Note, referring people to https://github.com/NixOS/nixpkgs/pull/43268 is not even especially helpful: it doesn't have any instructions about what the user should do, just that it is evidently feces.~ Yes it does ;)
