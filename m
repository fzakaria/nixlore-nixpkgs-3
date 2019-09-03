From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gnome3.gvfs: fix eval with allowAliases = false
Date: Tue, 03 Sep 2019 01:13:05 +0000
Message-ID: <67935.rc320063037@nixpkgs.nixlore.dev>
In-Reply-To: <67935.patch.8605b470ba3f@nixpkgs.nixlore.dev>
References: <67935@nixpkgs.nixlore.dev> <67935.patch.8605b470ba3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67935#discussion_r320063037
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-2/default.nix b/pkgs/desktops/gnome-2/default.nix
> @@ -57,8 +57,6 @@ lib.makeScope pkgs.newScope (self: with self; {
>  
>  #### DESKTOP
>  
> -  gvfs = pkgs.gvfs.override { gnome = self; };

`throw` for removed attribute?
