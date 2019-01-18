From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gnome3: add GNOME Flashback sessions option
Date: Fri, 18 Jan 2019 18:33:01 +0000
Message-ID: <53695.rc249143267@nixpkgs.nixlore.dev>
In-Reply-To: <53695.rc248827381@nixpkgs.nixlore.dev>
References: <53695@nixpkgs.nixlore.dev> <53695.rc248827381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53695#discussion_r249143267
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/misc/gnome-flashback/default.nix b/pkgs/desktops/gnome-3/misc/gnome-flashback/default.nix
> @@ -6,6 +6,8 @@
>  , glib
>  , gnome-bluetooth
>  , gnome-desktop
> +, gnome-flashback # for mkSessionForWm

Ah, sorry, see where it's used now.
