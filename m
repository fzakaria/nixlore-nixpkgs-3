From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome3.gconf: re-add as a pointer to the removal PR
Date: Fri, 24 Aug 2018 23:36:53 +0000
Message-ID: <45571.rc212777029@nixpkgs.nixlore.dev>
In-Reply-To: <45571.rc212641238@nixpkgs.nixlore.dev>
References: <45571@nixpkgs.nixlore.dev> <45571.rc212641238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45571#discussion_r212777029
X-GitHub-Login: jtojnar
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

I added tl;dr to the OP in the PR.
