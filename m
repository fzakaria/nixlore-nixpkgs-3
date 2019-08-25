From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/gnome3: split up
Date: Sun, 25 Aug 2019 23:53:38 +0000
Message-ID: <67466.rc317420475@nixpkgs.nixlore.dev>
In-Reply-To: <67466.rc317418918@nixpkgs.nixlore.dev>
References: <67466@nixpkgs.nixlore.dev> <67466.rc317418918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67466#discussion_r317420475
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/default.nix b/pkgs/desktops/gnome-3/default.nix
> @@ -21,36 +21,6 @@ lib.makeScope pkgs.newScope (self: with self; {
>  
>    maintainers = with pkgs.lib.maintainers; [ lethalman jtojnar hedning worldofpeace ];
>  
> -  corePackages = with gnome3; [

Do not see any downsides.
