From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gnome3: add GNOME Flashback sessions option
Date: Thu, 10 Jan 2019 11:37:54 +0000
Message-ID: <53695.rc246727128@nixpkgs.nixlore.dev>
In-Reply-To: <53695.rc246584753@nixpkgs.nixlore.dev>
References: <53695@nixpkgs.nixlore.dev> <53695.rc246584753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53695#discussion_r246727128
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/default.nix b/pkgs/desktops/gnome-3/default.nix
> @@ -332,6 +332,8 @@ lib.makeScope pkgs.newScope (self: with self; {
>  
>    gnome-flashback = callPackage ./misc/gnome-flashback { };
>  
> +  gnome-flashback-session = callPackage ./misc/gnome-flashback-session { };

I think two files are fine but they should be in the same directory.
