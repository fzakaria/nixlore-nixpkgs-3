From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gnome3: add GNOME Flashback sessions option
Date: Thu, 10 Jan 2019 11:44:44 +0000
Message-ID: <53695.rc246728911@nixpkgs.nixlore.dev>
In-Reply-To: <53695.rc246584753@nixpkgs.nixlore.dev>
References: <53695@nixpkgs.nixlore.dev> <53695.rc246584753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53695#discussion_r246728911
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/default.nix b/pkgs/desktops/gnome-3/default.nix
> @@ -332,6 +332,8 @@ lib.makeScope pkgs.newScope (self: with self; {
>  
>    gnome-flashback = callPackage ./misc/gnome-flashback { };
>  
> +  gnome-flashback-session = callPackage ./misc/gnome-flashback-session { };

Yeah, that makes sense.
